From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BCC Python 3 Support
Date: Sun, 17 Sep 2023 08:12:27 +0000
Message-ID: <45619.c1722421239@nixpkgs.nixlore.dev>
In-Reply-To: <45619@nixpkgs.nixlore.dev>
References: <45619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45619#issuecomment-1722421239
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just stumbled upon this. Found the package `pkgs.bcc` but couldn't make it work in a shell with python.

What does work is adding `python3.withPackages (ps: [ (ps.toPythonModule pkgs.bcc) ])` to the shell.

I wonder if adding this call to `pkgs.python3Packages` would be the right thing?
