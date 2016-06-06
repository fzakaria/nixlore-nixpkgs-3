From: "endian0A" <endian0A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Deprecated] - derenma 6/12
Date: Mon, 06 Jun 2016 12:12:17 +0000
Message-ID: <15844.c223941436@nixpkgs.nixlore.dev>
In-Reply-To: <15844@nixpkgs.nixlore.dev>
References: <15844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15844#issuecomment-223941436
X-GitHub-Login: endian0A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pull request closed.  I am such a git n00b, many apologies. I didn't realize that one pull request would reflect later commits to my fork.  I am reading more into git today to ensure that my changes are productive.

Bundler upgrade was due to a non-intuitive error messages when 'Gemfile' was not found in the relative path.  

Metasploit Update:
msfupdate 
- This app has a fixed requirement for bundler.  If ran on NixOS, it will attempt a 'git clone' and 'bundler install' inside of the current user profile, which is not the "NixOS way" of updating things.
- I will not link to dynamic ruby paths!  That was implemented during an earlier test to see if I could 'force' bundler to install itself and per earlier note, and NOT intended to be part of the pull.  Again, my mistake.
- These issues with msfupdate are best solved (in my opinion) by patching out (or not installing) msfupdate and maintaining a patch to resolve the dependency check for bundler.
