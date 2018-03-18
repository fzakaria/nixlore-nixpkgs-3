From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h5utils: init at 1.13.1
Date: Sun, 18 Mar 2018 12:20:36 +0000
Message-ID: <37092.c373994121@nixpkgs.nixlore.dev>
In-Reply-To: <37092@nixpkgs.nixlore.dev>
References: <37092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37092#issuecomment-373994121
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've implemented @nlewo's suggestions, but I've also extended the derivation with some optional dependencies so it could use another look; it seemed to me that different packages use slightly different ways to do this (nullable dependencies, or boolean flags), so please let me know if I should change the way I did it here.

Also, it seems that the tarball release currently does not include some build fixes needed for some of the optional dependencies, so I've asked the upstream author to cut a new release if possible. If no response is forthcoming I could switch to fetchFromGitHub after all.
