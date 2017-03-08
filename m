From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iproute2's buildFlags do not reference the derivation
Date: Wed, 08 Mar 2017 07:30:18 +0000
Message-ID: <23625.c284967984@nixpkgs.nixlore.dev>
In-Reply-To: <23625@nixpkgs.nixlore.dev>
References: <23625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23625#issuecomment-284967984
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making this change would prevent later integration of the config into a NixOS module, and mean having to modify iproute2 to modify its configuration. I'd say adding a configuration module to generate `/etc/iproute2` feels like the "right" way to solve this problem. I'm guessing that (or manual configuration in /etc) is what @wkennington had in mind in fa0b84c446a7 as well.
