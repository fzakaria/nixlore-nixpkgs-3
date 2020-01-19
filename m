From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 19 Jan 2020 18:45:42 +0000
Message-ID: <77578.c576033937@nixpkgs.nixlore.dev>
In-Reply-To: <77578@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#issuecomment-576033937
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I've applied all the requested changes to date. `acceptTerms` now defaults to false but I added an assertion so that it tells you to set it to true and links the LE legal repo. I phrased it in such a way that the LE repo is provided for convenience since it's the default but you should find your own CA's terms.

As for `--key-type` I added an option for that and coded in the default of `ec384` so that we control what type of certs generate and when they change, not lego.
