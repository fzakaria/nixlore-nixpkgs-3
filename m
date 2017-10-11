From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecryptfs: mount: No such file or directory
Date: Wed, 11 Oct 2017 22:13:00 +0000
Message-ID: <27574.c335964189@nixpkgs.nixlore.dev>
In-Reply-To: <27574@nixpkgs.nixlore.dev>
References: <27574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27574#issuecomment-335964189
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there is more to this issue.

While mounting one's ecryptfs home during login works with systemd v234, doing so at other times than login still doesn't work (also broken by v233 — dfebb66f65).

For instance:
```
[alice@nixos:~]$ ecryptfs-mount-private 
Enter your login passphrase:
Inserted auth tok with sig [ff44bacd5aec60ba] into the user session keyring
[    9.849387] Could not find key with description: [7b70c6c24e55c8ac]
[    9.849803] Could not find valid key in user session keyring for sig specified in mount option: [7b70c6c24e55c8ac]
[    9.850413] Error parsing options; rc = [-2]
mount: No such file or directory
```
(This was done in a VM started with the following command:
```bash
$ nix-build -K -E 'let pkgs = import <nixpkgs> {}; in with import <nixpkgs/nixos> { configuration = { services.mingetty.autologinUser = "root"; virtualisation.graphics = false; security.pam.enableEcryptfs = true; boot.kernelModules = [ "ecryptfs" ]; }; }; vm' && ./result/bin/run-nixos-vm
```
Then user `alice` was created and `ecryptfs-migrate-home -u alice` invoked)

While I wish I could explain why this happens, but I'm not entirely sure. Something to do with keyrings (user, user-session, session) and how they are somehow linked with each other. The discussion on this [thread](https://bugzilla.novell.com/show_bug.cgi?id=1045886) seems pretty good.

As discussed on that link, the fix is to load `pam_keyinit.so`. The thread seems to suggest that it's the right thing to do, independently of this bug as (I clumsily paraphrase) it separates the keyrings between different sessions of the same user (not sure why that's such a good thing).

The diff looks like this:
```diff
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index ede4ace5ed..d9e3a59f0d 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -317,6 +317,7 @@ let
           ${optionalString cfg.setEnvironment ''
             session required pam_env.so envfile=${config.system.build.pamEnvironment}
           ''}
+          session required pam_keyinit.so force revoke
           session required pam_unix.so
           ${optionalString cfg.setLoginUid
               "session ${
```
I'll be submitting a PR shorty.
