From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc module: Fix error with bitlbee channel closing tag missing a newline
Date: Fri, 26 May 2017 06:43:00 +0000
Message-ID: <26081.rc118642784@nixpkgs.nixlore.dev>
In-Reply-To: <26081.patch.2505203d7beb@nixpkgs.nixlore.dev>
References: <26081@nixpkgs.nixlore.dev> <26081.patch.2505203d7beb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26081#discussion_r118642784
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/znc.nix b/nixos/modules/services/networking/znc.nix
> @@ -53,7 +53,8 @@ let
>                    Server = ${net.server} ${lib.optionalString net.useSSL "+"}${toString net.port} ${net.password}
>                    ${concatMapStrings (c: "<Chan #${c}>\n</Chan>\n") net.channels}
>                    ${lib.optionalString net.hasBitlbeeControlChannel ''
> -                    <Chan &bitlbee></Chan>
> +                    <Chan &bitlbee>
> +                    </Chan>

oh dear, home-written xmlish parser.
