From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extra-container: 1.0.1 -> 1.1.0 (security fix)
Date: Tue, 15 Dec 2026 07:23:24 +0000
Message-ID: <602624.rc4925691686@nixpkgs.nixlore.dev>
In-Reply-To: <602624.patch.b99f7f3232d7@nixpkgs.nixlore.dev>
References: <602624@nixpkgs.nixlore.dev> <602624.patch.b99f7f3232d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602624#discussion_r4925691686
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215072324.4QIF8bumLraQBCBuMGb6N32w4CG8Du_uw61cOdV1CA8@z>

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -27,6 +27,8 @@
>  - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
>    For example, use `ip link add name br0 type bridge` instead of `brctl addbr br0`.
>  
> +- `extra-container` fixes a security issue: a local user could get their public key authorized for root SSH login to a container.

We usually do not add an entry note for "standard" security fixes in a package. Is there something specific here requiring an entry?
