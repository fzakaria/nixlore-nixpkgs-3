From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble building eclipse 3.5.2 in old nixpkgs from 2010 (aside: referencing "expired" binary caches)
Date: Fri, 15 Mar 2019 12:58:31 +0000
Message-ID: <57666.c473276013@nixpkgs.nixlore.dev>
In-Reply-To: <57666@nixpkgs.nixlore.dev>
References: <57666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57666#issuecomment-473276013
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c To be fair, currently the problem seems to be a matter of the old sha256 interface having been removed or somesuch / the cache being reorganized. Though in the theoretical case that sha256 is insecure I'm not sure what to do about that. 

I'd be quite happy if it was just a documentation problem, if it's a solution that's still reasonably viable for a user.

However currently what I did, was I had to run through the build process numerous times to collect the names of the failing fetches, and then google for the archives, and add them using `--add-fixed`
