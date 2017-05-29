From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lightdm does not "remember" user session
Date: Mon, 29 May 2017 20:05:50 +0000
Message-ID: <10349.c304723766@nixpkgs.nixlore.dev>
In-Reply-To: <10349@nixpkgs.nixlore.dev>
References: <10349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10349#issuecomment-304723766
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I couldn't quite figure out the state management - at a cursory glance `lightdm` process wants to clear out what it considers "stale" paths under `/var/lib/lightdm-data/`, including that `.cache` folder where the greeter wants to store its settings.. which sounds at odds with each other.
Wonder if perhaps that removal of patches actually fixes the issue here :smile:
