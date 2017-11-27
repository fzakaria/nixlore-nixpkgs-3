From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch: ignores file renames
Date: Mon, 27 Nov 2017 06:58:02 +0000
Message-ID: <32084.c347094462@nixpkgs.nixlore.dev>
In-Reply-To: <32084@nixpkgs.nixlore.dev>
References: <32084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-347094462
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg: Okay, which is probably because of that very commit, because it left in other git-specific extensions. Regardless of that, I just checked to verify whether this is problem persists in 0.3.4 and even in master and it's still the case, because `lsdiff` is simply dropping renames because they're essentially non-existing hunks.
