From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avro-c: init at 1.8.2
Date: Mon, 26 Feb 2018 22:29:39 +0000
Message-ID: <35658.rc170758150@nixpkgs.nixlore.dev>
In-Reply-To: <35658.patch.cd0d2444c60b@nixpkgs.nixlore.dev>
References: <35658@nixpkgs.nixlore.dev> <35658.patch.cd0d2444c60b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35658#discussion_r170758150
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/avro-c/default.nix b/pkgs/development/libraries/avro-c/default.nix
> @@ -1,35 +1,30 @@
> [...]
>      sha256 = "03pixl345kkpn1jds03rpdcwjabi41rgdzi8f7y93gcg5cmrhfa6";
>    };
>  
> -  patchPhase = ''
> -    substituteInPlace version.sh \
> -      --replace /bin/bash "$bash/bin/bash"
> +  postPatch = ''
> +    patchShebangs .

This fixed the build for me.
