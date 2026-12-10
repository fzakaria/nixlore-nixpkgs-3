From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/activation: use nixos-init during activation to deduplicate logic
Date: Thu, 10 Dec 2026 15:35:09 +0000
Message-ID: <527922.rc4874875271@nixpkgs.nixlore.dev>
In-Reply-To: <527922.rc3471581309@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev> <527922.rc3471581309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922#discussion_r4874875271
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153509.kFKYoDrHQ4FDcye__uXYemSX1uK8TkHsEbT6iPMWxwk@z>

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

This is done now in #595252 and I stacked this PR on top of that one.
