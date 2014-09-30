From: "user318" <user318@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vulnerable to CVE-2014-7186
Date: Tue, 30 Sep 2014 08:55:25 +0000
Message-ID: <4299.c57284918@nixpkgs.nixlore.dev>
In-Reply-To: <4299@nixpkgs.nixlore.dev>
References: <4299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4299#issuecomment-57284918
X-GitHub-Login: user318
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> our scripts in nixpkgs can assume that stdenv's sh is bash. IIRC it's even documented that it's safe to assume, and on some places we do use bash-specific features.

I think that is not so good. What is the problem to use reference to bash if you are using bash? :) I just found one of such. xsession startup script is using /bin/sh, and have bash-specific expansion: ${1:0:1}

> To attempt such conversions, we should be sure that dash is more secure in general, which I don't know.

Yes, I'm not 100% sure that it is secure. But I have 2 points here. Bash is vulnerable now and it is likely that some new vulnerablities may appear in near time, because of warmed interest. And generalization: less code - less place for bugs. :)

I wanted to start discussion of reasonability of this change. I think nixos's collective mind should look at all pros and cons and deside if this will be good or not in common. May be I better had to start this discussion in mail list, not here?

> Just to say, note that popen() and system() use /bin/sh afaik. Something may break.

Yes. This is the reason to not use bash for /bin/sh too. I thinks popen and system should not break by dash, because they should not use bash-specifics.
