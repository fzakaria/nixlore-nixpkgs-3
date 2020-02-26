From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: provide fallback for kernels with missing prlimit64
Date: Wed, 26 Feb 2020 16:12:32 +0000
Message-ID: <80961.c591508841@nixpkgs.nixlore.dev>
In-Reply-To: <80961@nixpkgs.nixlore.dev>
References: <80961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80961#issuecomment-591508841
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I don't understand some of the context here when we talk about the maintenance of such support. To be specific, let's talk about the maintenance of the patch suggested in my PR. So what are the possible downsides that we anticipate in this case? The way I understand it, is that if there is some change that we need to add to glibc, say, it will be a bump to the shiny new 2.31, then the patch might break (which it didn't do in two years [1], but let's assume it will). And then do we imagine that the person in charge of the update will do the due diligence and spend their effort into updating this patch for the system they very likely don't use. I think what is likely to happen is they will, just like you, very rationally, realize that there is a possible solution of just nuking the patches. And if they would go that way, then, that would require very minimal effort for them and there isn't much burden involved after all. What am I missing here? Or, perhaps, I'm not considering some other situation?

disclaimer: Please don't take it as if I'm building a straw man argument here. This is not my goal right now, I'm only seeking to improve my understanding of the issue.

[1] the patch did not require updates since it was added https://git.savannah.gnu.org/cgit/guix.git/log/gnu/packages/patches/glibc-reinstate-prlimit64-fallback.patch
