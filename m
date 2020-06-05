From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Fri, 05 Jun 2020 20:55:13 +0000
Message-ID: <88577.rc436159995@nixpkgs.nixlore.dev>
In-Reply-To: <88577.rc436129106@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.rc436129106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r436159995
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

you mean `format = "other";`?
this is required because buildPythonPackage defaults to looking for a `setup.py`
since we're defining an `installPhase`, `"other"` seems like the right option
