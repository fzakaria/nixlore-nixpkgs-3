From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support patching nixpkgs
Date: Sun, 21 Apr 2019 23:14:35 +0000
Message-ID: <59990.c485289398@nixpkgs.nixlore.dev>
In-Reply-To: <59990@nixpkgs.nixlore.dev>
References: <59990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59990#issuecomment-485289398
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some design decisions I took:

* I perform the patching as early as possible, right after the Nix version check. So the order of imports is:
  * `./default.nix`
  * ~`./patched.nix`~ EDIT: I moved the patching to `./default.nix`
  * `./pkgs/top-level/impure.nix`
  * `./pkgs/top-level/default.nix`

  I think this makes sense because now we can use this patch mechanism to patch the later phases.

*~I choose to implement this in a separate file `./patched.nix` instead of in `./default.nix` to separate concerns.~ However, I also don't mind merging this logic in `./default.nix` because then we end up with a single `.nix` again in the root of nixpkgs which might be nice.

* The `bootstrapPkgs` set, which the user can use to get the `fetchpatch` function from and which is used to perform the actual patching (i.e.`bootstrapPkgs.stdenvNoCC.mkDerivation {...}`), is a nixpkgs set configured for the specified `localSystem`. I think it makes sense to perform all work, including patching, on a builder for the specified `localSystem`. Although I'm not completely sure about this. Maybe `preferLocalBuild = true` might even be better here. I appreciate comments on this! 

* `bootstrapPkgs` has no overlays defined. This makes it possible to depend overlays on the patched content which I think is way more common than the other way around.
