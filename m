From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-checkup: init at 0.2.0
Date: Fri, 25 Oct 2019 07:38:54 +0000
Message-ID: <71919.rc338921932@nixpkgs.nixlore.dev>
In-Reply-To: <71919.rc338853289@nixpkgs.nixlore.dev>
References: <71919@nixpkgs.nixlore.dev> <71919.rc338853289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71919#discussion_r338921932
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/checkup.nix b/pkgs/tools/security/pass/extensions/checkup.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "etu";
> +    repo = "pass-checkup";
> +    rev = version;
> +    sha256 = "17fyf8zj535fg43yddjww1jhxfb3nbdkn622wjxaai2nf46jzh7y";
> +  };
> +
> +  buildInputs = [ coreutils curl findutils gnugrep gnused ];

@jonringer Other extensions seems to patch in by doing substitutes. So I've done it now.

But it doesn't fully work with gpg in a pure environment -- but pass can't decrypt things in the pure environment either so that should be fine.
