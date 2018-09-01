From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage, fetchcargo: optionally use the real config from cargo vendor
Date: Sat, 01 Sep 2018 12:59:11 +0000
Message-ID: <45889.c417858065@nixpkgs.nixlore.dev>
In-Reply-To: <45889@nixpkgs.nixlore.dev>
References: <45889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45889#issuecomment-417858065
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! 
I double checked:
* `nox-review` says no hash changed
* `nix-du` without `useRealVendorConfig` still requires the same hash
* `nix-du` builds with `useRealVendoConfig`
* `rls` (which I intend to package and requires this fix) builds fine
* The output of fetchcargo does not depend on the derivation name

The only thing which is missing is an update of the documentation
./doc/languages-frameworks/rust.section.md
to mention the `useRealVendorConfig` and use it in the example (so that newly ~written~ copy-pasted code uses it).
