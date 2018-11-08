From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquidsoap: make it find ladspa plugins
Date: Thu, 08 Nov 2018 12:08:09 +0000
Message-ID: <49891.rc231863256@nixpkgs.nixlore.dev>
In-Reply-To: <49891.patch.3dc63fdc3e1f@nixpkgs.nixlore.dev>
References: <49891@nixpkgs.nixlore.dev> <49891.patch.3dc63fdc3e1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49891#discussion_r231863256
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
> @@ -31,10 +31,12 @@ stdenv.mkDerivation {
>      sed ${toString packageFilters} PACKAGES.default > PACKAGES
>    '';
>  
> +  postFixup = ''wrapProgram $out/bin/liquidsoap --set LIQ_LADSPA_PATH /run/current-system/sw/lib/ladspa '';

Please wrap the line here:
```
  postFixup = ''
   ...
  '';
```
