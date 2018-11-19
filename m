From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Mon, 19 Nov 2018 23:12:43 +0000
Message-ID: <50747.rc234817471@nixpkgs.nixlore.dev>
In-Reply-To: <50747.patch.97d85b839a2d@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev> <50747.patch.97d85b839a2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#discussion_r234817471
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/traverso/default.nix b/pkgs/applications/audio/traverso/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +                  portaudio qtbase wavepack ];
> +
> +  cmakeFlags = [ "-DWANT_PORTAUDIO=1" "-DWANT_PULSEAUDIO=0" "-DWANT_MP3_ENCODE=1" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Cross-platform multitrack audio recording and audio editing suite";
> +    homepage = http://traverso-daw.org/;
> +    license = licenses.lgpl2;

```suggestion
    license = with licenses; [ gpl2Plus lgpl21Plus ];
```

Most source files contains the header for GPL-2+
```
Traverso is free software; you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation; either version 2 of the License, or
(at your option) any later version.
```

But some 3rd party contains a header indicating LGPL-2.1+ such as http://git.savannah.nongnu.org/cgit/traverso.git/tree/src/3rdparty/slv2/slv2/lv2.h
