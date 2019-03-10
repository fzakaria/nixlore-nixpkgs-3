From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: lm-sensor support
Date: Sun, 10 Mar 2019 22:12:56 +0000
Message-ID: <57044.rc264061731@nixpkgs.nixlore.dev>
In-Reply-To: <57044.rc263685513@nixpkgs.nixlore.dev>
References: <57044@nixpkgs.nixlore.dev> <57044.rc263685513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57044#discussion_r264061731
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -23,6 +23,11 @@ stdenv.mkDerivation rec{
>        $out/libexec/netdata/plugins.d/apps.plugin.org
>    '';
>  
> +  preConfigure = ''
> +    substituteInPlace collectors/python.d.plugin/python_modules/third_party/lm_sensors.py \
> +      --replace 'ctypes.util.find_library("sensors")' "\"${lm_sensors.out}/lib/libsensors.so\""

done !

It seems that `extensions.sharedLibrary` is already prefixed with a dot
