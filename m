From: "vytis" <vytis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carthage: init at 0.34.0
Date: Fri, 08 May 2020 10:28:15 +0000
Message-ID: <87199.c625750536@nixpkgs.nixlore.dev>
In-Reply-To: <87199@nixpkgs.nixlore.dev>
References: <87199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87199#issuecomment-625750536
X-GitHub-Login: vytis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I based it on how Swift itself is built - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/swift/default.nix. 

However another approach would be to just allow Swift Package Manager to fetch all dependencies from git repositories as in original code before patching. This would simplify the derivation but we would lose caching that Nix provides in this case. I am not sure how big of a problem it is, maybe it makes more sense to keep the derivation simple.
