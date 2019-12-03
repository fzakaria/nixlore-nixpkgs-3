From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectacle: add new kwayland dependency
Date: Tue, 03 Dec 2019 13:04:33 +0000
Message-ID: <74910.c561157848@nixpkgs.nixlore.dev>
In-Reply-To: <74910@nixpkgs.nixlore.dev>
References: <74910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74910#issuecomment-561157848
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit**: Nevermind, I forgot how the KDE packaging in nixpkgs specifies the source and version number outside of the main derivation file.
So fixing it like this is fine.

------

Any ideas why this suddenly broke? The last commit for that derivation on release-19.09 is from May 28. So probably a version bump of some dependency broke the build.
It might be a cleaner solution to add kwayland to the propagatedBuildInputs of the dependency causing the breakage.
