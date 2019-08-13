From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel generate-config.pl: Allow whitespace in values
Date: Tue, 13 Aug 2019 01:59:52 +0000
Message-ID: <66538.rc313195413@nixpkgs.nixlore.dev>
In-Reply-To: <66538.patch.92cc949f9f91@nixpkgs.nixlore.dev>
References: <66538@nixpkgs.nixlore.dev> <66538.patch.92cc949f9f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66538#discussion_r313195413
X-GitHub-Login: teto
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

do we still need the \S then ?
