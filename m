From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/activation: use nixos-init during activation to deduplicate logic
Date: Thu, 25 Jun 2026 09:29:30 +0000
Message-ID: <527922.rc3473308339@nixpkgs.nixlore.dev>
In-Reply-To: <527922.rc3471581309@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev> <527922.rc3471581309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922#discussion_r3473308339
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260625092930.zY2GhD-pesrRCVCIZ1HrwzuwgvygYbJE85B-ikmTs0A@z>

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

I agree that it would be nice to get rid of this, but I'm not sure that I'd like to combine that with this PR.

I think we should probably hardcode the mount calls for the things that systemd mounts for us into the scripted stage 1 script, and then drop those entries from filesystems.nix. So that we only mount them explicitly with the scripted initrd, and this code will then be removed when we remove scripted initrd.
I'm not exactly sure what to do about `/run/keys`, I'm not entirely sure what this is used for, but I didn't look into it in detail.

Then we can deprecate the options completely.
