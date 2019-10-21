From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Elm 0.19.1
Date: Mon, 21 Oct 2019 19:05:02 +0000
Message-ID: <71538.rc337188444@nixpkgs.nixlore.dev>
In-Reply-To: <71538.patch.5235b190459f@nixpkgs.nixlore.dev>
References: <71538@nixpkgs.nixlore.dev> <71538.patch.5235b190459f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71538#discussion_r337188444
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elmi-to-json.nix b/pkgs/development/compilers/elm/packages/elmi-to-json.nix
> @@ -1,27 +1,27 @@
> [...]
>    executableHaskellDepends = [ base ];
>    testHaskellDepends = [ base ];
> -  preConfigure = "hpack";
> +  prePatch = "hpack";
>    homepage = "https://github.com/stoeffel/elmi-to-json#readme";
> -  description = "Translates elmi binary files to JSON representation";
>    license = stdenv.lib.licenses.bsd3;
> -  maintainers = with stdenv.lib.maintainers; [ turbomack ];

not a big deal but you can keep me there. We should maybe define this in override rather than in this file so it can be easily regenerated though.
