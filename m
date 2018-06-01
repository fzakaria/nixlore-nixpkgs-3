From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld: -rpath can only be used when targeting Mac OS X 10.5 or later
Date: Fri, 01 Jun 2018 21:49:39 +0000
Message-ID: <40787.c394018518@nixpkgs.nixlore.dev>
In-Reply-To: <40787@nixpkgs.nixlore.dev>
References: <40787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40787#issuecomment-394018518
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't support versions of macOS older than 10.10 anymore, so there's no real reason for builds to use `-mmacosx-version-min` older than the `MACOSX_DEPLOYMENT_TARGET` we set in the stdenv.

Support for rpaths was introduced in 10.5 IIRC, that's really old now.
