From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hidpi: Reasonable defaults for high-density displays
Date: Sun, 24 May 2020 20:14:52 +0000
Message-ID: <88669.rc429671035@nixpkgs.nixlore.dev>
In-Reply-To: <88669.rc429660065@nixpkgs.nixlore.dev>
References: <88669@nixpkgs.nixlore.dev> <88669.rc429660065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88669#discussion_r429671035
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -497,8 +497,8 @@ sub in {
>      $modes =~ m/([0-9]+)x([0-9]+)/;
>      my $console_width = $1, my $console_height = $2;
>      if ($console_width > 1920) {
> -        push @attrs, "# High-DPI console";
> -        push @attrs, 'console.font = lib.mkDefault "${pkgs.terminus_font}/share/consolefonts/ter-u28n.psf.gz";';
> +        push @attrs, "# high-resolution display";
> +        push @attrs, 'hardware.video.hidpi.enable = lib.mkDefault true;';

IMHO it's a reasonable assumption that if we have lots of pixels it's okay to make stuff bigger, even if it's not correct in absolutely all cases.
