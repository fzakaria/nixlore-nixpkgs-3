From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong `self` and `pkgs` names in `all-packages.nix`
Date: Sun, 02 Dec 2018 14:50:30 +0000
Message-ID: <34881.c443513319@nixpkgs.nixlore.dev>
In-Reply-To: <34881@nixpkgs.nixlore.dev>
References: <34881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34881#issuecomment-443513319
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I do not know why it is needed, but I recall that changing it to be what overlays are expecting today, at the time of this reorganization, was a hash-changing operation.

`res` first got introduced as a `rec`, then as a special attribute in `all-packages.nix`, The fact that we did not got the same hash after going through the fix-point of a worrying issue, which is likely related to the way `stdenv` used to be defined. I do not know if the recent re-font of the `stdenv` to offer better support for cross-compilation will change or not this story.

Ideally `res` should be replaced by either `self`, `super` or `rec`, depending whether this is a package, a function or a function defined in `all-packages.nix`.
