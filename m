From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nixpkgs config: NIXPKGS_CONFIG -> <nixpkgs-config>
Date: Sun, 13 Aug 2017 16:30:52 +0000
Message-ID: <28240.c322052004@nixpkgs.nixlore.dev>
In-Reply-To: <28240@nixpkgs.nixlore.dev>
References: <28240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28240#issuecomment-322052004
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `nix.nixPath` overwrites the default, so if you want any of the default bits you have to copy them over yourself. This adds to the default value, so anyone using it won't get that, where they probably would have got `NIXPKGS_CONFIG`.

I'm not sure there's much we can do about this, short of making `nix.nixPath` configurable as an attribute set which could then be merged with the default. However, I don't think it's a bit problem, since it seems like almost nobody uses `NIXPGS_CONFIG`, since it's undocumented.
