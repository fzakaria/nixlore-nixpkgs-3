From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Fri, 18 Dec 2026 16:44:14 +0000
Message-ID: <598757.rc4980388655@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4886807371@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4886807371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4980388655
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218164414.8Xx391t5tldGsRpIj_soR9rDsUGVQZ6eQV2kbeAWWVY@z>

> diff --git a/pkgs/by-name/fr/frugally-deep/package.nix b/pkgs/by-name/fr/frugally-deep/package.nix
> @@ -63,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
>        {
>          frugally-deep = finalAttrs.finalPackage;
>        };
> -  passthru.updateScript = gitUpdater;

no, the package cannot be changed independently of it's use in miopen tests. It not updating because this statement was invalid saved wasted time/effort. Atm /7 /10 happen to both work with this version. That diverges somewhere 10.1/10.2/10.3.
