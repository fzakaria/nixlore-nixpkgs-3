From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afterburn: init at 4.6.0
Date: Thu, 21 Jan 2021 13:01:26 +0000
Message-ID: <68680.rc561862120@nixpkgs.nixlore.dev>
In-Reply-To: <68680.rc560730464@nixpkgs.nixlore.dev>
References: <68680@nixpkgs.nixlore.dev> <68680.rc560730464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68680#discussion_r561862120
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/afterburn/default.nix b/pkgs/tools/admin/afterburn/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  patchPhase = ''
> +    substituteInPlace ./systemd/afterburn-checkin.service --replace /usr/bin $out/bin
> +    substituteInPlace ./systemd/afterburn-firstboot-checkin.service --replace /usr/bin $out/bin
> +    substituteInPlace ./systemd/afterburn-sshkeys@.service.in --replace /usr/bin $out/bin
> +    substituteInPlace ./systemd/afterburn.service --replace /usr/bin $out/bin
> +
> +  '';

addressed.
