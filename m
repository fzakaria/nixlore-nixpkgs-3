From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 11:35:04 +0000
Message-ID: <16654.rc97976445@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.e92b8402b05f@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.e92b8402b05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r97976445
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/permissions-wrappers/default.nix b/nixos/modules/security/permissions-wrappers/default.nix
> @@ -0,0 +1,198 @@
> [...]
> +        the Ambient set so that the real program cannot modify its own
> +        capabilities!! This may be too restrictive for cases in which
> +        the real program needs cap_setpcap but it at least leans on
> +        the side security paranoid vs. too relaxed.
> +
> +        The attribute `setcap` defaults to false and it will create a
> +        wrapper program but never set the capability set on it. This
> +        is done so that you can remove a capability sent entirely from

`capability sent`? set maybe?
