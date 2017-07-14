From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cleanup pkgs/top-level/python-packages.nix
Date: Fri, 14 Jul 2017 16:55:23 +0000
Message-ID: <27379.rc127500886@nixpkgs.nixlore.dev>
In-Reply-To: <27379.patch.a9ab6fd782bd@nixpkgs.nixlore.dev>
References: <27379@nixpkgs.nixlore.dev> <27379.patch.a9ab6fd782bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379#discussion_r127500886
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/discid/default.nix b/pkgs/development/python-modules/discid/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "b39d443051b26d0230be7a6c616243daae93337a8711dd5d4119bb6a0e516fa8";
> +  };
> +
> +  patchPhase = ''
> +    substituteInPlace discid/libdiscid.py \
> +      --replace '_open_library(_LIB_NAME)' "_open_library('${pkgs.libdiscid}/lib/libdiscid.so.0')"

then you would write:

```
substituteInPlace discid/libdiscid.py \
  --replace '_open_library(_LIB_NAME)' "_open_library('${libdiscid}/lib/libdiscid.so.0')"
```
