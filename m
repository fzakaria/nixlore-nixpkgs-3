From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Fri, 05 Jun 2020 23:27:50 +0000
Message-ID: <88577.rc436205433@nixpkgs.nixlore.dev>
In-Reply-To: <88577.rc436129106@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.rc436129106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r436205433
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -0,0 +1,98 @@
> [...]
> +  # long name is long
> +  lname = "inactive-windows-transparency";
> +  pname = "sway-${lname}";
> +  version = sway-unwrapped.version;
> +
> +  src = sway-unwrapped.src;
> +
> +  format = "other";

> If yes

it does not do anything in build or configure phase so disabling those
same for grimshot, thanks
(can't seem to disable installCheckPhase in buildPythonPackage though)
