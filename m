From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MMA: use python3
Date: Fri, 03 Aug 2018 15:30:51 +0000
Message-ID: <44407.rc207583183@nixpkgs.nixlore.dev>
In-Reply-To: <44407.patch.dc629c64c9c3@nixpkgs.nixlore.dev>
References: <44407@nixpkgs.nixlore.dev> <44407.patch.dc629c64c9c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44407#discussion_r207583183
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/MMA/default.nix b/pkgs/applications/audio/MMA/default.nix
> @@ -18,7 +18,7 @@
>      sed -i 's@/usr/bin/arecord@/${alsaUtils}/bin/arecord@g' util/mma-splitrec.py
>      sed -i 's@/usr/bin/timidity@/${timidity}/bin/timidity@g' mma-splitrec
>      sed -i 's@/usr/bin/timidity@/${timidity}/bin/timidity@g' util/mma-splitrec.py
> -    find . -type f | xargs sed -i 's@/usr/bin/env python@${python}/bin/python@g'
> +    find . -type f | xargs sed -i 's@/usr/bin/env python@${python3}/bin/python@g'

`${python3.interpreter}`
