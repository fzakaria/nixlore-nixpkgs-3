From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Thu, 20 Aug 2020 13:29:50 +0000
Message-ID: <49413.rc473973809@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473926758@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473926758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r473973809
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      touch $out/bin/opencollective-postinstall
> +      chmod +x $out/bin/opencollective-postinstall
> +    '';
> +  };
> +in
> +nodePackages."epgstation-git+https://github.com/l3tnun/EPGStation.git#v1.7.4".override (drv: {

Yes, it seems to be the way node2nix works for git urls. I couldn't refer to the Epgstation derivation without specifying the full version.
