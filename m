From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kibi: init at 0.2.0
Date: Tue, 28 Apr 2020 21:07:48 +0000
Message-ID: <85852.rc416923284@nixpkgs.nixlore.dev>
In-Reply-To: <85852.patch.3c758161ccab@nixpkgs.nixlore.dev>
References: <85852@nixpkgs.nixlore.dev> <85852.patch.3c758161ccab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85852#discussion_r416923284
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kibi/default.nix b/pkgs/applications/editors/kibi/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, rustPlatform }:
> +
> +with rustPlatform;
> +
> +buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage rec {
```
Since it's only used once, not really worth using a ``with ...;`` statement.
