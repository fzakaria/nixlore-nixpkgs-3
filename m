From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediathekview: 9 -> 13.2.1
Date: Fri, 18 Jan 2019 11:03:36 +0000
Message-ID: <38964.rc249004580@nixpkgs.nixlore.dev>
In-Reply-To: <38964.rc248984781@nixpkgs.nixlore.dev>
References: <38964@nixpkgs.nixlore.dev> <38964.rc248984781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38964#discussion_r249004580
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
> @@ -1,31 +1,31 @@
> [...]
> -    license = stdenv.lib.licenses.gpl3;
> -    maintainers = [ maintainers.chaoflow ];
> -    platforms = platforms.linux;  #  also macOS and cygwin, but not investigated, yet
> +    description = "Offers access to the Mediathek of different tv stations (ARD, ZDF, Arte, etc.)";
> +    homepage = https://mediathekview.de/;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ chaoflow moredread ];
> +    platforms = platforms.all;

The limiting factor here would be probably our bash wrapper that does not run as it is on windows. But I think it should work apart from that.
