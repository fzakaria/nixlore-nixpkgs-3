From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5 setup hook sets -fPIC which can break builds
Date: Sat, 20 Aug 2016 15:03:45 +0000
Message-ID: <17862.c241204991@nixpkgs.nixlore.dev>
In-Reply-To: <17862@nixpkgs.nixlore.dev>
References: <17862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17862#issuecomment-241204991
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `-fPIC`, a number of non-KDE CMake-based builds fail because the upstream developers don't respect Qt's compile flag requirements. I will remove it; I would rather break builds written by folks who don't know what they're doing than break builds written by folks who do.
