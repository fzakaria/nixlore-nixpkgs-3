From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libtool on darwin
Date: Sun, 08 Feb 2015 12:44:29 +0000
Message-ID: <6163.c73409301@nixpkgs.nixlore.dev>
In-Reply-To: <6163@nixpkgs.nixlore.dev>
References: <6163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6163#issuecomment-73409301
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin how is this handled in pure-darwin? If the package uses Apple
libtool on Darwin and GNU libtool elsewhere that should be codified or
patched, right?

On Thu Feb 05 2015 at 2:12:42 AM Anthony Cowley notifications@github.com
wrote:

> In order to build crypto++ on darwin, I had to override nativeBuildInputs
> to use binutils instead of libtool. The problem, I think, is that the
> libtool dependency pulls in GNU libtool which takes different flags than
> Apple's libtool. Tweaking the definition of libtool in all-packages is
> tricky as it tends to run into infinite recursion.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6163.
