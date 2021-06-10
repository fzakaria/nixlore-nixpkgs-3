From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID wrappers (i.e. `sudo`) do not work in FHSEnvs
Date: Thu, 10 Jun 2021 11:50:02 +0000
Message-ID: <69338.c858553862@nixpkgs.nixlore.dev>
In-Reply-To: <69338@nixpkgs.nixlore.dev>
References: <69338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69338#issuecomment-858553862
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@foosinn This is actually not surprising and actually the expected behavior (at least by me), because the version of sudo that you now have in the PATH is the one from the Nix store, which does not have (and cannot have) the SUID bit set.

What is more surprising is this:
```console
user@nixos:~$ nix-shell -E '{pkgs ? import <nixpkgs> {} }: (pkgs.buildFHSUserEnv { name = "test"; targetPkgs = _: [];}).env'
[nix-shell:~]$ which sudo
/run/wrappers/bin/sudo
[nix-shell:~]$ sudo whoami
sudo: /nix/store/yx5zifiwsc7zbd54zs7l8i4a6nrrg6wf-wrapper.c:195: main: Assertion `!(st.st_mode & S_ISUID) || (st.st_uid == geteuid())' failed.
Aborted (core dumped)
```
So even though the correct SUID wrapper is called it doesn't work.

*N.B.:* The same happens for `pkgs.buildFHSUserEnvBubblewrap`
