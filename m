From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: lm-sensor support
Date: Fri, 08 Mar 2019 07:18:40 +0000
Message-ID: <57044.rc263685513@nixpkgs.nixlore.dev>
In-Reply-To: <57044.patch.df885360a6d3@nixpkgs.nixlore.dev>
References: <57044@nixpkgs.nixlore.dev> <57044.patch.df885360a6d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57044#discussion_r263685513
X-GitHub-Login: Mic92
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

To make it work on macOS as well:

```suggestion
      --replace 'ctypes.util.find_library("sensors")' "\"${lm_sensors.out}/lib/libsensors.${stdenv.hostPlatform.extensions.sharedLibrary}\""
```
