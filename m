From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2019.2.0 -> 3000.2
Date: Wed, 29 Apr 2020 18:46:21 +0000
Message-ID: <85561.rc417534214@nixpkgs.nixlore.dev>
In-Reply-To: <85561.rc416943915@nixpkgs.nixlore.dev>
References: <85561@nixpkgs.nixlore.dev> <85561.rc416943915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85561#discussion_r417534214
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
> @@ -1,21 +1,38 @@
> [...]
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      # Can be unpinned once https://github.com/saltstack/salt/issues/56007 is resolved
> +      msgpack = super.msgpack.overridePythonAttrs (
> +        oldAttrs: {
> +          version = "0.6.2";
> +          src = oldAttrs.src.override {
> +            version = "0.6.2";

Thanks for the review, I changed it
