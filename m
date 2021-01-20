From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemu: init at 2.6.0
Date: Wed, 20 Jan 2021 15:26:56 +0000
Message-ID: <82004.rc561052413@nixpkgs.nixlore.dev>
In-Reply-To: <82004.patch.302773e58051@nixpkgs.nixlore.dev>
References: <82004@nixpkgs.nixlore.dev> <82004.patch.302773e58051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82004#discussion_r561052413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nemu/default.nix b/pkgs/applications/misc/nemu/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/nemuTUI/nemu";
> +    description = "Ncurses UI for QEMU";
> +    license = stdenv.lib.licenses.bsd2;
> +    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
> +    platforms = with stdenv.lib.platforms; linux;

```suggestion
    license = lib.licenses.bsd2;
    maintainers = [ lib.maintainers.matthiasbeyer ];
    platforms = with lib.platforms; linux;
```
