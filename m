From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.breathe fails to build
Date: Sun, 25 Sep 2016 09:16:51 +0000
Message-ID: <18945.c249411484@nixpkgs.nixlore.dev>
In-Reply-To: <18945@nixpkgs.nixlore.dev>
References: <18945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18945#issuecomment-249411484
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error often happens when the package is Python 2.x only. Judging from the trove classifiers this package is indeed only supported on Python 2.x. Therefore, we should set `disabled = isPy3k;`
