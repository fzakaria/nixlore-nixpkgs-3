From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curaLulzbot: 15.02.1-1.03-5064 -> 3.6.18
Date: Tue, 07 May 2019 12:46:16 +0000
Message-ID: <61054.rc281610120@nixpkgs.nixlore.dev>
In-Reply-To: <61054.rc281475946@nixpkgs.nixlore.dev>
References: <61054@nixpkgs.nixlore.dev> <61054.rc281475946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61054#discussion_r281610120
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/lulzbot.nix b/pkgs/applications/misc/cura/lulzbot.nix
> @@ -1,58 +1,42 @@
> [...]
> -
> -     longDescription = ''
> -       Cura LulzBot Edition is a fork of the 3D printing/slicing
> -       software from Ultimaker, with changes to support 3D printers
> -       from Aleph Objects.
> -     '';
> +  preFixup = ''
> +    sed -i 's,^import cura.CuraApplication$,import Savitar; import cura.CuraApplication,' "$out/bin/cura-lulzbot"

Thank you for the review. I've squashed the change 80b975d75c0 in, and checked that the output file is identical / the executable still runs correctly.
