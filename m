From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: support specifying location of public keys for ssh transport
Date: Sat, 30 Jul 2016 04:02:31 +0000
Message-ID: <4004.c236339860@nixpkgs.nixlore.dev>
In-Reply-To: <4004@nixpkgs.nixlore.dev>
References: <4004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4004#issuecomment-236339860
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I think this is basically solved by `fetchgitPrivate` which uses the `SSH_AUTH_SOCK` to reuse your SSH agent instead of passing in a specific private key.  However, I'm also going to suggest two possible enhancements to the implementation of `fetchgitPrivate`.

First, using a variation on the gist that @zimbatm linked to, I can successfully build the repository by replacing `fetchgit` with `fetchgitPrivate` (and fixing the `sha256` field):
``` nix
# default.nix

{ pkgs ? import <nixpkgs> {} }:

pkgs.buildRubyGem rec {
  src = pkgs.fetchgitPrivate {
    url = "git@github.com:flori/json.git";
    rev = "80e8213ce940005a1c7314793d39a0c4cc786821";
    sha256 = "0ki6a4vnccb86rmssbc5x3d067zvkhyi6y973068hz81q0rjqf8a";
  };
  gemName = "json";
  version = "1.8.3";
  sha256 = "1nsby6ry8l9xg3yw4adlhk2pnc7i0h0rznvcss4vk3v74qg0k8lc";
}
```
... and supplying the appropriate SSH config file and `SSH_AUTH_SOCK` on the command line (since that is how `fetchgitPrivate` is configured to work):
``` haskell
nix-build default.nix -I ssh-config-file=/path/to/.ssh/config -I ssh-auth-sock=$SSH_AUTH_SOCK
```
So that alone is probably enough to mark this issue closed, but I'd like to also suggest two improvements to `fetchgitPrivate` to reduce the need to supply these parameters on the command line:
- Use `impureEnvVars` to automatically inherit the `SSH_AUTH_SOCK` from the user's environment
- Supply the configuration file directly as a `nix` argument

This would involve simplifying `pkgs/build-support/fetchgit/private.nix` to this:
``` nix
{ fetchgit, writeScript, openssh, stdenv }:

sshConfigFile: fetchGitArgs:

derivation ((fetchgit fetchGitArgs).drvAttrs // {
  impureEnvVars = [ "SSH_AUTH_SOCK" ];

  GIT_SSH = writeScript "fetchgit-ssh" ''
    #! ${stdenv.shell}
    exec -a ssh ${openssh}/bin/ssh -F ${sshConfigFile} "$@"
  '';
})
```
... and then you'd just provide the `~/.ssh/config` file in `nix`:
``` nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.buildRubyGem rec {
  src = pkgs.fetchgitPrivate /path/to/.ssh/config {
    url = "git@github.com:flori/json.git";
    rev = "80e8213ce940005a1c7314793d39a0c4cc786821";
    sha256 = "0ki6a4vnccb86rmssbc5x3d067zvkhyi6y973068hz81q0rjqf8a";
  };
  gemName = "json";
  version = "1.8.3";
  sha256 = "1nsby6ry8l9xg3yw4adlhk2pnc7i0h0rznvcss4vk3v74qg0k8lc";
}
```
... and now you can run the build command without any command line arguments:
``` bash
$ nix-build default.nix
```
Would people be okay with that proposed change?
