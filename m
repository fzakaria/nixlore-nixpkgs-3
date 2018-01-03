From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 3.4.1 -> 3.5.0
Date: Wed, 03 Jan 2018 17:57:43 +0000
Message-ID: <33367.rc159487533@nixpkgs.nixlore.dev>
In-Reply-To: <33367.rc159485703@nixpkgs.nixlore.dev>
References: <33367@nixpkgs.nixlore.dev> <33367.rc159485703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33367#discussion_r159487533
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/platformio/chrootenv.nix b/pkgs/development/arduino/platformio/chrootenv.nix
> @@ -30,5 +32,9 @@ buildFHSUserEnv {
>      platforms = with platforms; linux;
>    };
>  
> +  extraInstallCommands = ''
> +    ln -s $out/bin/platformio $out/bin/pio
> +  ''a

fixed
