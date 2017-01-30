From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Mon, 30 Jan 2017 15:57:20 +0000
Message-ID: <16654.c276101078@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-276101078
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While discussing with @teh, I realized if we went the route of exercising with CI to populate the binary cache that my current solution, which smooshes all the wrappers into one derivation, should instead generate individual derivations per-wrapper so we can get cache-hits for each one. As @edolstra pointed out, adding even just one wrapper to the set re-generates the entire set; but this should be simple to generate derivations per-wrapper.

@7c6f434c and @edolstra what do you think of that?
