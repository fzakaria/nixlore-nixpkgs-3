From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: Remove $LD_LIBRARY_PATH handling
Date: Mon, 29 Jan 2018 14:22:05 +0000
Message-ID: <34259.c361260013@nixpkgs.nixlore.dev>
In-Reply-To: <34259@nixpkgs.nixlore.dev>
References: <34259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34259#issuecomment-361260013
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly unrelated, but I will just leave this here as a comment:

The only reason why `cmakeFlags = "-DOVERRIDE_VERSION=${version}";` is needed is because awesome is being built from git. In tarballs there is a file called `.version_stamp` that provides this information (but obviously this file should not be in git). Can anyone figure out why this was switched from the release tarballs to building from git in the 4.0 -> 4.1 update?
