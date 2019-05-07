From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curaLulzbot: 15.02.1-1.03-5064 -> 3.6.18
Date: Tue, 07 May 2019 06:26:53 +0000
Message-ID: <61054.rc281475946@nixpkgs.nixlore.dev>
In-Reply-To: <61054.patch.784c69adfad9@nixpkgs.nixlore.dev>
References: <61054@nixpkgs.nixlore.dev> <61054.patch.784c69adfad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61054#discussion_r281475946
X-GitHub-Login: Mic92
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

`substituteInPlace` is preferred here because it complains if no substitution has been made (at least as a logging message).
