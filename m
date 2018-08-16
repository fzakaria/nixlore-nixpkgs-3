From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "nixos: rename system.{stateVersion,defaultChannel} -> system.nixos.\1"
Date: Thu, 16 Aug 2018 01:22:25 +0000
Message-ID: <44107.c413391843@nixpkgs.nixlore.dev>
In-Reply-To: <44107@nixpkgs.nixlore.dev>
References: <44107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44107#issuecomment-413391843
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'd also like to see better justification for reverting something that's been in place almost 4 months.

The previous naming was in place for almost three years (since the 15.09 release). This restores the situation back to that.

> Next time, can we put in the deprecation warning + aliases, then schedule the actual deprecation as part of the 18.09 release? That way, you all have a solid 6 months to quarrel about it, without catching innocent bystanders in the crossfire.

Well, the thing is that (IMHO) these sort of changes shouldn't have been merged in the first place without going through the RFC process (given that the proposed changes essentially require every single NixOS user to modify their configs, I feel that is appropriate) where the concerns of deprecation warning + aliases could be raised. But there is essentially no enforcement on making people actually do that. So currently reverts seem to be the only counter to this current trend where anybody can break existing stuff  as they want based on justifications like "[some thing] is not even something I think we should have" or "I just don't care about backwards compatibility as much".
