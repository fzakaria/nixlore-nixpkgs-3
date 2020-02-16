From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.spyder broken
Date: Sun, 16 Feb 2020 09:02:11 +0000
Message-ID: <80083.c586683455@nixpkgs.nixlore.dev>
In-Reply-To: <80083@nixpkgs.nixlore.dev>
References: <80083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80083#issuecomment-586683455
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcus7070 did you run into any issues with code completions with 3.3.x? 

We won't be able to fulfill the dependency requirements for 4.x (specifically, the jedi package version), so it is probably best to revert to 3.3.x. However, that constraint was added because of issues with newer versions. Given the 3.3.x also needs jedi, I would expect those issues to exist there as well. If that is the case, reverting is pointless and we should just disable the version constraint.
