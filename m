From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afterburn: init at 4.6.0
Date: Wed, 20 Jan 2021 07:28:30 +0000
Message-ID: <68680.rc560730464@nixpkgs.nixlore.dev>
In-Reply-To: <68680.patch.4e57aa0ecc6a@nixpkgs.nixlore.dev>
References: <68680@nixpkgs.nixlore.dev> <68680.patch.4e57aa0ecc6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68680#discussion_r560730464
X-GitHub-Login: SuperSandro2000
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

```suggestion
    substituteInPlace ./systemd/afterburn.service --replace /usr/bin $out/bin
  '';
```
