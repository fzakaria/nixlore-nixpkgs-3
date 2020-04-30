From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mpv plugin bookmark 20180320.lua
Date: Thu, 30 Apr 2020 09:32:15 +0000
Message-ID: <79092.rc417880126@nixpkgs.nixlore.dev>
In-Reply-To: <79092.patch.c03129063bcc@nixpkgs.nixlore.dev>
References: <79092@nixpkgs.nixlore.dev> <79092.patch.c03129063bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79092#discussion_r417880126
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/bookmark.nix b/pkgs/applications/video/mpv/scripts/bookmark.nix
> @@ -0,0 +1,24 @@
> [...]
> +  name = "mpv-plugin-bookmark-${version}.lua";
> +  version = "20180320";
> +
> +  src = fetchFromGitHub {
> +    owner = "yozorayuki";
> +    repo = "mpv-plugin-bookmark";
> +    rev = "08fa0a415a4a220a91b8436ca681e3da92120b9d";
> +    sha256 = "0ann6c2rajy36a6w72l2q6288r6v03ha278i5qh5hk6r9q6gkhy8";

You can return `fetchFromGithub` directly instead of wrapping it into a `stdenv.mkDerivation`.

Checksum also needs a fix in that case:

```suggestion
    name = "mpv-plugin-bookmark-20180320.lua";
    sha256 = "0ann6c2rajy36a6w72l2q6288r6v03ha278i5qh5hk6r9q6gkhy8";
    postFetch = ''
      cp bookmark.lua $out
    '';
    meta = with lib; {
      description = "mpv plugin to record your playing history for each folder and you can choose resume to play next time";
      homepage = https://github.com/yozorayuki/mpv-plugin-bookmark;
      license = licenses.asl20;
      maintainers = [ maintainers.mschneider ];
    };
```
