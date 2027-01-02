From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domoticz: 2026.4 -> 2027.1
Date: Sat, 02 Jan 2027 13:41:32 +0000
Message-ID: <610385.rc5122624345@nixpkgs.nixlore.dev>
In-Reply-To: <610385.r6590316642@nixpkgs.nixlore.dev>
References: <610385@nixpkgs.nixlore.dev> <610385.r6590316642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610385#discussion_r5122624345
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102134132.M_mAv_1FMoMelrRdkHaY6RxZUSsheDjlNsLTFAH0xg0@z>

> diff --git a/pkgs/by-name/do/domoticz/package.nix b/pkgs/by-name/do/domoticz/package.nix
> @@ -4,7 +4,7 @@
>    fetchFromGitHub,
>    makeWrapper,
>    cmake,
> -  python3,
> +  python315,

Blocking: we need a comment explaining why the package needs Python 3.15.  In particular, it's important to note that (presumably) we require *at least* 3.15. Right now, this change means we're using 3.15 rather than the default of 3.14, but when the default becomes (say) 3.16 in future, it'll look like this is asking for an explicit downgrade from the default unless there's a comment explaining otherwise.
