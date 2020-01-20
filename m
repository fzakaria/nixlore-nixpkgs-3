From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] gcc: remove versions 4.9 and 5
Date: Mon, 20 Jan 2020 18:30:53 +0000
Message-ID: <77985.c576388237@nixpkgs.nixlore.dev>
In-Reply-To: <77985@nixpkgs.nixlore.dev>
References: <77985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77985#issuecomment-576388237
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27,
I see a value in having "old" compilers available and maintained in the tree. I don't consider to be old, they are used and supported in production. The 4.8 is the default in RHEL 7 and, I believe, also Ubuntu Trusty. The gcc 4.9 is the default in Debian Jessie, and also it is the first release with "complete" support of C++11, so, I believe, many projects opted to work with that version.

It also is a bit suspicious to me that you say that 4.8 is working, but not 4.9 or 5.0, which makes me think that nothing is fundamentally wrong with modern glibc support in any of these compilers. If we delete the expressions now, they will not be coming back, and, to me, this just doesn't seem to be the right occasion to do so.

While I'm writing all of this, I also need to acknowledge that I'm not the one doing all the hard work here. Thus my thumbs down is only meant to be there in hope that people taking the final decision would think twice. I think, if we were to go for the "lazy" approach here, a compromise solution would be to mark the compilers in question as broken and push the work of fixing them onto the interested people.
