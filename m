From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-kyodialog3: init at 8.1601
Date: Sat, 28 Apr 2018 12:04:44 +0000
Message-ID: <39511.rc184851420@nixpkgs.nixlore.dev>
In-Reply-To: <39511.patch.ea5787ad5291@nixpkgs.nixlore.dev>
References: <39511@nixpkgs.nixlore.dev> <39511.patch.ea5787ad5291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39511#discussion_r184851420
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/kyodialog3/default.nix b/pkgs/misc/cups/drivers/kyodialog3/default.nix
> @@ -1,34 +1,34 @@
> [...]
>    dontStrip = true;
>  
>    src = fetchzip {
>      url = "https://usa.kyoceradocumentsolutions.com/content/dam/kdc/kdag/downloads/technical/executables/drivers/kyoceradocumentsolutions/us/en/Kyocera_Linux_PPD_Ver_${version}.tar.gz";
>      sha256 = "11znnlkfssakml7w80gxlz1k59f3nvhph91fkzzadnm9i7a8yjal";
>    };
>  
> +  nativeBuildInputs = [ autoPatchelfHook ];

Binaries look good to me, but can you check they still work for you?
