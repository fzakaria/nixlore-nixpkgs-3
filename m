From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Wed, 19 Jun 2019 18:10:37 +0000
Message-ID: <63494.rc295435643@nixpkgs.nixlore.dev>
In-Reply-To: <63494@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#discussion_r295435643
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/why3/with_provers.nix b/pkgs/applications/science/logic/why3/with_provers.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, makeWrapper, why3 }:
> +solvers:

It would be much better to make the `solvers` parameter an argument of the attrset, rather than adding a second functional parameter. For one, I think you have an error in `all-packages.nix` since you only use `callPackage` on the file itself, which (I don't think, but haven't checked) will not work.

Furthermore, by having `solvers` as an ordinary argument in the attrset, it makes performing overrides much more natural, like any other package -- any `packageOverrides` settings just have to modify the `solvers` parameter and they're done, rather than doing a sort of callPackage/import/pass arguments dance.
