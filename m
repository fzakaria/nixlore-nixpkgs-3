From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mari0: init at 1.6.2
Date: Thu, 07 May 2020 19:03:40 +0000
Message-ID: <87034.rc421727962@nixpkgs.nixlore.dev>
In-Reply-To: <87034.patch.ed5943c9b103@nixpkgs.nixlore.dev>
References: <87034@nixpkgs.nixlore.dev> <87034.patch.ed5943c9b103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87034#discussion_r421727962
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mari0/default.nix b/pkgs/games/mari0/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    chmod +x $out/bin/${pname}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Crossover between Super Mario Bros. and Portal";
> +    platforms = platforms.linux;
> +    license = licenses.mit;
> +    downloadPage = http://stabyourself.net/mari0/;

```suggestion
    downloadPage = "https://stabyourself.net/mari0/";
```
Quote URL per RFC 45, use SSL when you can.
