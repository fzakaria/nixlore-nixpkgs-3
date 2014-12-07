From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Sun, 07 Dec 2014 11:36:45 +0000
Message-ID: <5194.c65934466@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65934466
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read through this now, and I have some nitpicks:
- ultimate-lighter and ultimate-lightest are equivalent. (copy&paste error? I found by chance; I didn't really check such details.)
- IIRC I read somewhere that Xft.dpi is only for some leagcy applications and is best set to `96`.
- `includeUserConf`: we do this twice now, beware: `${fontconfig}/etc/fonts/fonts.conf` and the nixos module. I don't see why one way is noticeably better than the other, but we shouldn't do it twice.
- _(probably for later or maybe I'm over-engineering) It might be nice to abstract this, as I feel that what these modules do is what `makeFontsConf` in nixpkgs is meant to do. Some people might like to e.g. wrap a particular package not to use hinting, etc..._

I think we should merge it (after addressing the double-inclusion). I'm sorry I have so little time for nix-related stuff these weeks.
