From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add rubyMinimal
Date: Fri, 13 Dec 2019 18:55:18 +0000
Message-ID: <75566.rc357784860@nixpkgs.nixlore.dev>
In-Reply-To: <75566.patch.c3babde5739e@nixpkgs.nixlore.dev>
References: <75566@nixpkgs.nixlore.dev> <75566.patch.c3babde5739e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75566#discussion_r357784860
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9312,6 +9312,20 @@ in
>      ruby_2_5
>      ruby_2_6;
>  
> +  rubyMinimal = ruby.override {
> +    useRailsExpress = false;
> +    rubygemsSupport = false;
> +    zlibSupport = false;
> +    opensslSupport = false;

What are you using ruby for that does not support HTTPS/HTTP with deflate support?
