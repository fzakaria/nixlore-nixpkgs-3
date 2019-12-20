From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: pin colorama to 0.4.1
Date: Fri, 20 Dec 2019 13:10:03 +0000
Message-ID: <76092.rc360365683@nixpkgs.nixlore.dev>
In-Reply-To: <76092.rc360344707@nixpkgs.nixlore.dev>
References: <76092@nixpkgs.nixlore.dev> <76092.rc360344707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76092#discussion_r360365683
X-GitHub-Login: terlar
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

Hmm, interesting, seems to work.

I was looking at the wrong place:
https://github.com/aws/aws-cli/blob/1.16.266/setup.py#L46
Instead of:
https://github.com/aws/aws-cli/blob/1.16.266/setup.py#L49

Will update to this, that explains why this didn't break until just recently, was a bit surprised as how to it was working up until now.
