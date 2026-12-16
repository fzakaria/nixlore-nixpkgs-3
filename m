From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartes: init at 3-unstable-2026-12-15
Date: Wed, 16 Dec 2026 06:21:05 +0000
Message-ID: <602816.rc4941641645@nixpkgs.nixlore.dev>
In-Reply-To: <602816.rc4935813151@nixpkgs.nixlore.dev>
References: <602816@nixpkgs.nixlore.dev> <602816.rc4935813151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602816#discussion_r4941641645
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cartes/osmand-icons/default.nix b/pkgs/by-name/ca/cartes/osmand-icons/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +in
> +
> +stdenvNoCC.mkDerivation {
> +  name = "cartes-osmand-icons";
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitea {

I think you missed this instance in pkgs/by-name/ca/cartes/osmand-icons/default.nix

Also please resolve this comment once you push it.

To further support why using fetchFromCodeberg is better see https://github.com/NixOS/nixpkgs/pull/483216#pullrequestreview-3731219159

And no it is not extreme, codeberg is not using Gitea, it is a hard fork Forgejo. Gitea and Forgejo both diverge from each other already, requiring special conditional handling in their nixos modules. It's not unreasonable for the fetchers to diverge, see for eg. https://github.com/NixOS/nixpkgs/pull/513072
