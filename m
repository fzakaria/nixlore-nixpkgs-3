From: "stevelr" <stevelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extra-container: 1.0.1 -> 1.1.0 (security fix)
Date: Wed, 16 Dec 2026 00:13:18 +0000
Message-ID: <602624.rc4938861555@nixpkgs.nixlore.dev>
In-Reply-To: <602624.rc4925691686@nixpkgs.nixlore.dev>
References: <602624@nixpkgs.nixlore.dev> <602624.rc4925691686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602624#discussion_r4938861555
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216001318.1Gak6bMoX5hwngOboxDknNMmEpYCRtM4LSzH82vvLMI@z>

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -27,6 +27,8 @@
>  - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
>    For example, use `ip link add name br0 type bridge` instead of `brctl addbr br0`.
>  
> +- `extra-container` fixes a security issue: a local user could get their public key authorized for root SSH login to a container.

I reworded it to focus on what breaks and how to fix it.

extra.enableSSH = true now fails evaluation without a key, and the --ssh key moved out of /tmp, so users have to change their builds or scripts.

Update: squashed the change into one commit
