From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Wed, 12 Feb 2020 16:20:12 +0000
Message-ID: <79925.c585286719@nixpkgs.nixlore.dev>
In-Reply-To: <79925@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#issuecomment-585286719
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andir What do you mean by "credentials"? Accessibility of storage bucket is controlled (at least in our case) by service account. If you mean nix signing key, then it is provided like this in the post build hook:
> 
> ```
> exec nix copy --to http://localhost:3000?secret-key=/run/keys/nix_signing_key \$OUT_PATHS
> ```
> 
> Added the test to `all-tests.nix`.

Where does that service account come from if I run this on my laptop?
