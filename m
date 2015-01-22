From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: detect when nixpkgs needs newer Nix
Date: Thu, 22 Jan 2015 16:12:05 +0000
Message-ID: <5883.c71045684@nixpkgs.nixlore.dev>
In-Reply-To: <5883@nixpkgs.nixlore.dev>
References: <5883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5883#issuecomment-71045684
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps a very simple "primop" for referring to a nix package, much like `nix-install-package`. I was stuck on an old version yesterday, which was a little painful (following https://nixos.org/wiki/How_to_update_when_nix_is_too_old_to_evaluate_nixpkgs#Installing_via_Command_Line).

Then nixpkgs would have a default.nix that says something like:

``` nix
let 
  nix = builtins.fetchNixPackage {
    url    = "http://nixos.org/some/canonical/path/to/1.8/";
    sha256 = "blablablablabalbalbalbabobloblaw";
  };
  # Could also have a builtins.hostNix, if you want a handle to the parent nix
  # for the purposes of testing a prerelease version, etc.
in builtins.evaluateWithNix nix ./pkgs/top-level/all-packages.nix
```

Then everything is fully self-describing. If you want to run/test a prerelease version, you have a flag that optionally refers to `builtins.hostNix` instead of the canonical nix. You probably wouldn't want the `evaluateWithNix` to affect the hash of the thing evaluated, even though that makes me uneasy.

Is this too weird? Flawed somehow?
