From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vagrant: broken due incorrect bundler version
Date: Mon, 26 Mar 2018 13:36:56 +0000
Message-ID: <36880.c376168228@nixpkgs.nixlore.dev>
In-Reply-To: <36880@nixpkgs.nixlore.dev>
References: <36880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36880#issuecomment-376168228
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same situation on unstable. Clean $HOME again without .vagrant and .gem invoked with the nix-shell command from above:
```
[nix-shell:~]$ vagrant plugin install libvirt
==> vagrant: A new version of Vagrant is available: 2.0.3!
==> vagrant: To upgrade visit: https://www.vagrantup.com/downloads.html
Installing the 'libvirt' plugin. This can take a few minutes...
Bundler, the underlying system Vagrant uses to install plugins,
reported an error. The error is shown below. These errors are usually
caused by misconfigured plugin installations or transient network
issues. The error from Bundler is:
conflicting dependencies ffi (~> 0.6.3) and ffi (= 1.9.18)
  Activated ffi-1.9.18
  which does not match conflicting dependency (~> 0.6.3)
  Conflicting dependency chains:
    ffi (= 1.9.18), 1.9.18 activated
  versus:
    libvirt (> 0), 0.1.0 activated, depends on
    ffi (~> 0.6.3)
```
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09pre133621.56fb68dcef4 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
