From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-pass: 1.3.2 -> 1.4.3
Date: Sat, 17 Sep 2016 19:55:41 +0000
Message-ID: <18705.rc79290865@nixpkgs.nixlore.dev>
In-Reply-To: <18705.patch.927084ee80fd@nixpkgs.nixlore.dev>
References: <18705@nixpkgs.nixlore.dev> <18705.patch.927084ee80fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18705#discussion_r79290865
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/rofi-pass.nix b/pkgs/tools/security/pass/rofi-pass.nix
> @@ -1,15 +1,14 @@
> [...]
> -  version = "1.3.2";
> +  version = "1.4.3";
>  
> -  src = fetchgit {
> -    url = "https://github.com/carnager/rofi-pass";
> -    rev = "refs/tags/${version}";
> -    sha256 = "1xqp8s0yyjs2ca9mf8lbz8viwl9xzxf5kk1v68v9hqdgxj26wgls";
> +  src = fetchurl {

Generated archives tend to have unstable hashes, please consider using `fetchFromGitHub` instead.
