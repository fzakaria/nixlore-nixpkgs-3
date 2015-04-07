From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Tue, 07 Apr 2015 21:24:17 +0000
Message-ID: <6952.c90736700@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-90736700
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops. $NIX_BUILD_TOP was suppose to be escaped.

Including pkgconfig and setting PKG_CONFIG_PATH from the build environment seems to work. I'm building a few toolchains now to make sure.

PATH also needs to be set since setup would do that too. There are two options here, either set PATH from the build environment to make it explicit, or to a user's existing PATH. Personally setting PATH explicitly seems better so a user's environment doesn't affect ct-ng. The downside is then they'll have to override ct-ng (or submit a fix) if they try to build a configuration that has dependencies we haven't accounted for.
