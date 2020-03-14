From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectm: adopt, Qt{4->5}, {2->3}1.3, patch rpath, clean-up closure
Date: Sat, 14 Mar 2020 19:27:51 +0000
Message-ID: <82427.rc392612925@nixpkgs.nixlore.dev>
In-Reply-To: <82427.patch.b830e120315d@nixpkgs.nixlore.dev>
References: <82427@nixpkgs.nixlore.dev> <82427.patch.b830e120315d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82427#discussion_r392612925
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/projectm/default.nix b/pkgs/applications/audio/projectm/default.nix
> @@ -1,57 +1,66 @@
> [...]
> -    ++ optionals withLibvisual [ libvisual SDL ]
> -    ++ optional withJack libjack2
> -    ++ optional withPulseAudio libpulseaudio
> -    ;
> +  fixupPhase = ''
> +    # NOTE: 2019-10-05: Upstream inserts the src path buring build into ELF rpath, so must delete it out
> +    # upstream report: https://github.com/projectM-visualizer/projectm/issues/245
> +    for entry in $out/bin/* ; do

How is this supposed to work if this is not `$bin/bin/*`?
