From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications fail due to xcb plugin mismatch
Date: Sun, 10 Sep 2017 12:05:13 +0000
Message-ID: <24256.c328338378@nixpkgs.nixlore.dev>
In-Reply-To: <24256@nixpkgs.nixlore.dev>
References: <24256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24256#issuecomment-328338378
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For Tribler, I added this line to the wrapper which fixes it. Is that the recommended solution?

I believe setting that variable in the wrapper will break the application under KDE.

It should not be necessary for you to do anything. If it is, then there is a bug I need to fix in our modified Qt plugin loader. Just to check, you have the package installed in `environment.systemPackages` or by `nix-env`, right?
