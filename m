From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: 0.4.0 -> 0.5.0
Date: Fri, 17 Aug 2018 15:23:32 +0000
Message-ID: <45267.rc210945346@nixpkgs.nixlore.dev>
In-Reply-To: <45267.rc210925672@nixpkgs.nixlore.dev>
References: <45267@nixpkgs.nixlore.dev> <45267.rc210925672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45267#discussion_r210945346
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-review/default.nix b/pkgs/tools/package-management/nix-review/default.nix
> @@ -3,27 +3,23 @@
> [...]
> -
> -  preFixup = ''
> -    wrapProgram $out/bin/nix-review --prefix PATH : ${stdenv.lib.makeBinPath [
> -      git nix
> -    ]}
> -  '';
> +  makeWrapperArgs = [
> +    "--prefix" "PATH" ":" "${lib.makeBinPath [ nix git ]}"

:(
I see this is common pattern:
```
$ rg makeBin $(rg buildPython . -l)
misc/lollypop-portal/default.nix
49:      --prefix PATH : "${stdenv.lib.makeBinPath [ easytag kid3 ]}"

applications/video/gnomecast/default.nix
20:    gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ ffmpeg ]})

applications/misc/kitty/default.nix
46:    wrapProgram "$out/bin/kitty" --prefix PATH : "$out/bin:${stdenv.lib.makeBinPath [ imagemagick xsel ]}"

applications/virtualization/virt-manager/default.nix
52:    gappsWrapperArgs+=(--prefix PATH : "${makeBinPath [ cpio e2fsprogs file findutils gzip ]}")

development/tools/vcstool/default.nix
18:  makeWrapperArgs = ["--prefix" "PATH" ":" "${stdenv.lib.makeBinPath [ git bazaar subversion ]}"];

tools/X11/xpra/default.nix
64:      --prefix PATH : ${stdenv.lib.makeBinPath [ getopt xorgserver xauth which utillinux pulseaudio ]}
72:  #  sed -i '4iexport PATH=${stdenv.lib.makeBinPath [ getopt xorgserver xauth which utillinux ]}\${PATH:+:}\$PATH' $out/bin/xpra

tools/X11/xpra/gtk3.nix
58:      --prefix PATH : ${stdenv.lib.makeBinPath [ getopt xorgserver xauth which utillinux ]}
67:  #  sed -i '4iexport PATH=${stdenv.lib.makeBinPath [ getopt xorgserver xauth which utillinux ]}\${PATH:+:}\$PATH' $out/bin/xpra

tools/backup/duplicity/default.nix
24:      --prefix PATH : "${stdenv.lib.makeBinPath [ gnupg ncftp rsync ]}"

tools/graphics/pywal/default.nix
15:  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ imagemagick feh ]}" ];

tools/text/invoice2data/default.nix
12:  makeWrapperArgs = ["--prefix" "PATH" ":" "${stdenv.lib.makeBinPath [ imagemagick xpdf tesseract ]}" ];

tools/package-management/nix-review/default.nix
23:    wrapProgram $out/bin/nix-review --prefix PATH : ${stdenv.lib.makeBinPath [

tools/misc/youtube-dl/default.nix
38:    in [ ''--prefix PATH : "${lib.makeBinPath packagesToBinPath}"'' ];

tools/compression/dtrx/default.nix
9:  archivers = lib.makeBinPath ([ gnutar lhasa rpm binutils cpio gzip p7zip cabextract unshield ]

applications/networking/mailreaders/mailpile/default.nix
35:      --prefix PATH ":" "${stdenv.lib.makeBinPath [ gnupg1orig openssl ]}" \

applications/version-management/git-and-tools/git-big-picture/default.nix
20:      --prefix PATH ":" ${ stdenv.lib.makeBinPath buildInputs  }

development/tools/misc/gdbgui/default.nix
23:      --prefix PATH : ${stdenv.lib.makeBinPath [ gdb ]}
```
