From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexio: unstable -> 1.0-RC1
Date: Fri, 24 Feb 2017 15:35:31 +0000
Message-ID: <23140.rc102964791@nixpkgs.nixlore.dev>
In-Reply-To: <23140.patch.1fe6ed53925f@nixpkgs.nixlore.dev>
References: <23140@nixpkgs.nixlore.dev> <23140.patch.1fe6ed53925f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23140#discussion_r102964791
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hexio/default.nix b/pkgs/development/tools/hexio/default.nix
> @@ -3,11 +3,11 @@
> [...]
>  
>    src = fetchFromGitHub {
>      sha256 = "08jxkdi0gjsi8s793f9kdlad0a58a0xpsaayrsnpn9bpmm5cgihq";
> -    rev = "f6f963bd0fcd2808977e0ad82dcb3100691cdd7c";
> +    rev = "version-${version}";
>      owner = "vanrein";
>      repo = "hexio";
>    };

glibc is passed explicit to buildInputs, which looks strange to me. This could be removed probably as well
