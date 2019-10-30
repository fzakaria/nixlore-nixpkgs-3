From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.50 -> 5.51
Date: Wed, 30 Oct 2019 16:50:38 +0000
Message-ID: <69460.rc340736899@nixpkgs.nixlore.dev>
In-Reply-To: <69460.patch.1ec1fc26eb82@nixpkgs.nixlore.dev>
References: <69460@nixpkgs.nixlore.dev> <69460.patch.1ec1fc26eb82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69460#discussion_r340736899
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -1,13 +1,21 @@
> [...]
>  
>    src = fetchurl {
>      url = "mirror://kernel/linux/bluetooth/${name}.tar.xz";
> -    sha256 = "048r91vx9gs5nwwbah2s0xig04nwk14c5s0vb7qmaqdvighsmz2z";
> +    sha256 = "1fpbsl9kkfq6mn6n0dg4h0il4c7fzhwhn79gh907k5b2kwszpvgb";
>    };
>  
>    pythonPath = with python3.pkgs; [

pygobject2 should not be needed since 2014 (https://github.com/RadiusNetworks/bluez/commit/7adf8d09b4ba060ecb223e36fd6678aa52ab0af1)
