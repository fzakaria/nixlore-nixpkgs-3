From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Rework grsecurity support
Date: Fri, 02 Sep 2016 18:36:39 +0000
Message-ID: <16107.c244454962@nixpkgs.nixlore.dev>
In-Reply-To: <16107@nixpkgs.nixlore.dev>
References: <16107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16107#issuecomment-244454962
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I deleted the non-ZFS assertion in the grsecurity module and the `meta.broken` line set to true for grsecurity in the SPL (Solaris Porting Layer; a ZFS dependency) package definition, enabled grsecurity, and ran `nixos-rebuild`; SPL indeed failed to build. ([The build error](https://gist.github.com/8573/471be9e26052e20e9d216f5656227ea3), in case it's useful.)
