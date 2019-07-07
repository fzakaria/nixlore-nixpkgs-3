From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity: newly-enabled tests all fail
Date: Sun, 07 Jul 2019 23:05:22 +0000
Message-ID: <64416.c509037708@nixpkgs.nixlore.dev>
In-Reply-To: <64416@nixpkgs.nixlore.dev>
References: <64416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64416#issuecomment-509037708
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could *not* reproduce this error on a GalliumOS VM:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.18-galliumos, GalliumOS, 3.0 (Bismuth)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(strager): `"nixpkgs-19.09pre184803.d567c486ca5"`
 - nixpkgs: `/home/strager/.nix-defexpr/channels/nixpkgs`
```
(The build also succeeded for a Debian VM and a NixOS VM.)

@simon-weber, can you share the full output of `nix-build --check '<nixpkgs>' -A duplicity`?
