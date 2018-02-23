From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awsebcli: clean up derivation
Date: Fri, 23 Feb 2018 07:23:05 +0000
Message-ID: <35380.rc170181236@nixpkgs.nixlore.dev>
In-Reply-To: <35380.patch.411b7869d2d8@nixpkgs.nixlore.dev>
References: <35380@nixpkgs.nixlore.dev> <35380.patch.411b7869d2d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35380#discussion_r170181236
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -2,70 +2,52 @@
> [...]
> -
> -        src = super.fetchPypi {
> -          inherit (oldAttrs) pname;
> -          inherit version;
> +    packageOverrides = self: super: {
> +      cement = super.cement.overridePythonAttrs (oldAttrs: {
> +        src = oldAttrs.src.override {
> +          version = "2.8.2";

`inherit version;`
