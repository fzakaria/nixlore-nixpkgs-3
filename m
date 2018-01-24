From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error while building Sage
Date: Wed, 24 Jan 2018 19:59:25 +0000
Message-ID: <31714.c360255271@nixpkgs.nixlore.dev>
In-Reply-To: <31714@nixpkgs.nixlore.dev>
References: <31714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31714#issuecomment-360255271
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, even with sandboxing on, I get the following error: https://gist.github.com/siddharthist/9351b741f82652248e8dfb0cf4569fe3 

Weird 😞. Maybe there's something peculiar about how I'm building? Here's what I executed:
```bash
git remote add timokau https://github.com/timokau/nixpkgs
git fetch --all
git checkout timokau/sage-fix-shebangs
nix-build --option build-use-sandbox true -A sage . &> sage.log
```
