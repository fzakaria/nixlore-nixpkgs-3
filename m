From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hbkit: init at 0.5.4
Date: Fri, 13 Nov 2026 18:48:51 +0000
Message-ID: <550225.rc4567285353@nixpkgs.nixlore.dev>
In-Reply-To: <550225.patch.c951484e902b@nixpkgs.nixlore.dev>
References: <550225@nixpkgs.nixlore.dev> <550225.patch.c951484e902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550225#discussion_r4567285353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113184851.TDcTRbFMIp8yd6schAGdOxqAqmXjSy7xxoKajqmVk5c@z>

> diff --git a/pkgs/by-name/hb/hbkit/package.nix b/pkgs/by-name/hb/hbkit/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      Synology software. It restores the original directory tree and mtimes,
> +      verifies every chunk against the checksums stored in the archive, and can
> +      read client-side encrypted archives given the password. Includes a
> +      full-screen browser (hbk-tui) and can work against an archive kept in S3 or
> +      R2 over an rclone mount.
> +    '';
> +    homepage = "https://github.com/YordiLorenzo/hbkit";
> +    changelog = "https://github.com/YordiLorenzo/hbkit/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/YordiLorenzo/hbkit/releases/tag/${finalAttrs.src.tag}";
```
