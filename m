From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: pin colorama to 0.4.1
Date: Fri, 20 Dec 2019 12:00:41 +0000
Message-ID: <76092.rc360344707@nixpkgs.nixlore.dev>
In-Reply-To: <76092.patch.7a99d1e392c2@nixpkgs.nixlore.dev>
References: <76092@nixpkgs.nixlore.dev> <76092.patch.7a99d1e392c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76092#discussion_r360344707
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
> @@ -7,6 +7,13 @@
>  let
>    py = python3.override {
>      packageOverrides = self: super: {
> +      colorama = super.colorama.overridePythonAttrs (oldAttrs: rec {
> +        version = "0.3.9";

0.4.1 would also be ok
