From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/activation: use nixos-init during activation to deduplicate logic
Date: Thu, 25 Jun 2026 02:56:29 +0000
Message-ID: <527922.rc3471581309@nixpkgs.nixlore.dev>
In-Reply-To: <527922.patch.538f3ae46c20@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev> <527922.patch.538f3ae46c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922#discussion_r3471581309
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260625025629.EL5yIp-fyBy80kb3T1-s_UIUvZ7UGEfdhpX7uQIu0Ds@z>

> diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
> @@ -1,11 +1,68 @@
> [...]
> +                m.fstype.as_str(),
> +                flags,
> +                data.as_c_str(),
> +            )
> +            .with_context(|| format!("Failed to mount {}", m.mountpoint))?;
> +        }
> +    }
> +    Ok(())

I've wanted to get rid of this whole idea of "special file systems" for a long time now, and this is probably the right time to do it. They're handled by `systemd` and it haven't really made sense for a long time; see https://github.com/NixOS/nixpkgs/blob/66271738346fb9a3ffaa6d9594b002da8204ae43/nixos/modules/tasks/filesystems.nix#L543 and how we're supposed to keep it in sync with upstream but don't
