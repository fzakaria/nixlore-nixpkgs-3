From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre fails to build (QT incompatibility?)
Date: Mon, 20 Jul 2015 10:35:48 +0000
Message-ID: <7897.c122843202@nixpkgs.nixlore.dev>
In-Reply-To: <7897@nixpkgs.nixlore.dev>
References: <7897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7897#issuecomment-122843202
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the clientform failure, I'm going to venture to guess---I know _nothing_ about python infrastructure---that maybe pypi has changed to an https-only model, and the build system is (quite sensibly) unwilling to pull from anywhere other than the listed URL (which is http:, not https:)?

I'm going to try tweaking the URL locally and see if that allows it to build, and if so, I'll send a PR.
