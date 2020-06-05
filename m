From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Fri, 05 Jun 2020 21:26:25 +0000
Message-ID: <88577.rc436171508@nixpkgs.nixlore.dev>
In-Reply-To: <88577.rc436125416@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.rc436125416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r436171508
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -0,0 +1,98 @@
> [...]
> +    url = "https://raw.githubusercontent.com/swaywm/sway/${rev}/contrib/grimshot.1";
> +    sha256 = "191xxjfhf61gkxl3b0f694h0nrwd7vfnyp5afk8snhhr6q7ia4jz";
> +  };
> +
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  phases = [ "installPhase" "fixupPhase" "checkPhase" ];

i did that because it tried to unpack `$src` or `$srcs`
fixed by changing the line to `dontUnpack = true;`
and changing to `installCheckPhase`
