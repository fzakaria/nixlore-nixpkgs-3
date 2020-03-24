From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: 2019.5.281 -> 2020.0.166 (Linux only)
Date: Tue, 24 Mar 2020 20:22:25 +0000
Message-ID: <83277.rc397436559@nixpkgs.nixlore.dev>
In-Reply-To: <83277.patch.335e09735236@nixpkgs.nixlore.dev>
References: <83277@nixpkgs.nixlore.dev> <83277.patch.335e09735236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83277#discussion_r397436559
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -31,8 +32,8 @@ in stdenvNoCC.mkDerivation {
>        })
>      else
>        (fetchurl {
> -        url = "https://registrationcenter-download.intel.com/akdlm/irc_nas/tec/15816/l_mkl_${version}.tgz";
> -        sha256 = "0zkk4rrq7g44acxaxhpd2053r66w169mww6917an0lxhd52fm5cr";
> +        url = "http://registrationcenter-download.intel.com/akdlm/irc_nas/tec/16318/l_mkl_${version}.tgz";

Thank you for doing this!  I've been trying from time to time for weeks now, but the Intel download site kept refusing to give me the download link [1].  

Anyways, any reason why we have to move to HTTP instead of HTTPS?  HTTPS works just fine on my machine.

```suggestion
        url = "https://registrationcenter-download.intel.com/akdlm/irc_nas/tec/16318/l_mkl_${version}.tgz";
```

Also, while we're here, let's quote the meta.homepage for https://github.com/NixOS/rfcs/pull/45

[1] https://software.intel.com/en-us/forums/intel-math-kernel-library/topic/841834
