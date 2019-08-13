From: "singron" <singron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel generate-config.pl: Allow whitespace in values
Date: Tue, 13 Aug 2019 05:08:44 +0000
Message-ID: <66538.rc313221407@nixpkgs.nixlore.dev>
In-Reply-To: <66538.rc313195413@nixpkgs.nixlore.dev>
References: <66538@nixpkgs.nixlore.dev> <66538.rc313195413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66538#discussion_r313221407
X-GitHub-Login: singron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
> @@ -28,7 +28,7 @@
>  while (<ANSWERS>) {
>      chomp;
>      s/#.*//;
> -    if (/^\s*([A-Za-z0-9_]+)(\?)?\s+(\S+)\s*$/) {
> +    if (/^\s*([A-Za-z0-9_]+)(\?)?\s+(.*\S)\s*$/) {

Without the terminating `\S`, the `.*` will match trailing whitespace. The original pattern ignored leading and trailing whitespace and I didn't want to change that behavior.
