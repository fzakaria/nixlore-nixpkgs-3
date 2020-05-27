From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: init at unstable-2020-06-19
Date: Wed, 27 May 2020 11:46:42 +0000
Message-ID: <88821.c634606792@nixpkgs.nixlore.dev>
In-Reply-To: <88821@nixpkgs.nixlore.dev>
References: <88821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88821#issuecomment-634606792
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding licensing, sm64pc depends on n64-fast32-engine, which has a license stating that the source can be redistributed, but not the binary. This would definitely have to be marked as unfree.

Ah, okay. Switching to that :+1: 

> To avoid the infinite recursion, you could rename the argument to something other than baseRom, but you could also just directly set the default:

Thank you! learning new things every day haha. I've just pushed a WIP thing that makes use of that, and this works fine except for 1 problem: I can't replace the hash of `baseRom` based on the region being used. In other languages that'd be a simple if statement, but that doesn't seem to do the trick here. Input would be much appreciated.

Edit: I guess people would be messing with overwrites anyway, so they could easily do that themselves. Though preferably we'd handle that i think.

Note that i also added an `region` attribute, as we need to set some stuff according to that.
