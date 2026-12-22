From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Tue, 22 Dec 2026 19:34:39 +0000
Message-ID: <603760.rc5022830767@nixpkgs.nixlore.dev>
In-Reply-To: <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r5022830767
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -196,6 +270,79 @@ in
> [...]
> +
> +          Also keep in mind that encrypting your credentials may not provide
> +          full protection against a particularly sophisticated attacker, as dTPMs may be
> +          susceptible to bus sniffing attacks, and fTPMs may be susceptible to other
> +          exploits that can compromise their internal state.
> +
> +          Therefore, it is recommended to avoid including credentials that cannot be
> +          easily revoked or distrusted.

Tbh I find this to be vague enough to not be useful. I wouldn't even know how to act on this advice (and I feel I have more background knowledge than maybe the average NixOS user).

Pointing out that this is not a silver bullet is Ok and maybe linking to another third party source about the topic could also be interesting. Otherwise I'd rather not have the passages in this description.
