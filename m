From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to exclude some package from environment.systemPackages?
Date: Fri, 08 Dec 2017 09:43:32 +0000
Message-ID: <32405.c350219668@nixpkgs.nixlore.dev>
In-Reply-To: <32405@nixpkgs.nixlore.dev>
References: <32405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-350219668
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That doesn't necessarily mean it's installed: it may have been pulled in as a dependence of any other derivation that referenced it somehow.
You can do `nix-store -q --referrers /nix/store/dwf5l21li4cq9kr6sb2mp0wnbxwz08k5-cifs-utils-6.6` to found out which one[s].
