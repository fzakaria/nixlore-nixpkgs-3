From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] gcc: remove versions 4.9 and 5
Date: Mon, 20 Jan 2020 19:42:23 +0000
Message-ID: <77985.c576407884@nixpkgs.nixlore.dev>
In-Reply-To: <77985@nixpkgs.nixlore.dev>
References: <77985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77985#issuecomment-576407884
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: when I wanted to send that post, I've seen that @thoughtpolice answered as well and skimmed over it, so I might just repeat stuff here :) 

> The 4.8 is the default in RHEL 7 and, I believe, also Ubuntu Trusty.

Not sure if I misunderstand your point, but both are LTS distros that exist for a while, right? This change affects nixos-unstable and the upcomming release.

> It also is a bit suspicious to me that you say that 4.8 is working, but not 4.9 or 5.0, which makes me think that nothing is fundamentally wrong with modern glibc support in any of these compilers.

Both GCC-versions used headers that were deprecated and removed from glibc and upstream didn't publish a version which fixes that. From my own perspective, the other option (well, apart from starting to have multiple glibc versions, but I'm really not sure which side-effects this will cause) would be to patch GCC accordingly and I'm not sure if we want to take that burden.

Please note that we don't have a `gcc48Stdenv` defined atm, so this compiler is hardly used.

> While I'm writing all of this, I also need to acknowledge that I'm not the one doing all the hard work here. Thus my thumbs down is only meant to be there in hope that people taking the final decision would think twice.

Ah, no worries :) IMHO it's perfectly fine to raise concerns by such a change, no matter if they contribute to this change or not!

> I think, if we were to go for the "lazy" approach here, a compromise solution would be to mark the compilers in question as broken and push the work of fixing them onto the interested people.

Hmm, I see. What should happen with the affected packages I either fixed or dropped?
