From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iana-etc: 2.30 -> 20170321
Date: Tue, 21 Mar 2017 00:38:31 +0000
Message-ID: <23621.c287941689@nixpkgs.nixlore.dev>
In-Reply-To: <23621@nixpkgs.nixlore.dev>
References: <23621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23621#issuecomment-287941689
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been reworked one last time to :
1. fetch latest content directly from IANA
2. use `curl` instead of `fetchurl` because it is not the right tool for the job : in this situation we want to fetch content from a trusted third-party over a secure channel rather than being able to check a hash

With this Nix(OS) won't rely on a third-party for the generation of system files (like the old _iana-etc_ package).
Also : this needs virtually no maintenance. Once it runs on Hydra, it will continuously produce `etc` files from the most up-to-date information available at build time.
