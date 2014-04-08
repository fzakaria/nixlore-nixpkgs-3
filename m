From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make glibc compilation more pure.
Date: Tue, 08 Apr 2014 06:16:41 +0000
Message-ID: <2131.c39815105@nixpkgs.nixlore.dev>
In-Reply-To: <2131@nixpkgs.nixlore.dev>
References: <2131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2131#issuecomment-39815105
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't suggest we shouldn't use those binaries.  What I suggest is that
the bootstrap should work with a wide variety of compilers/binutils, and
they should all produce the same identical output.

You are probably aware of this lecture.
http://cm.bell-labs.com/who/ken/trust.html

And the solution to the problem is to be able to bootstrap from a variety
of trust bases, that is, bootstrap binaries.  So we shouldn't rely on too
many modern features or GNUisms for the bootstrap binaries.

On Mon, Apr 7, 2014 at 6:59 PM, Shea Levy notifications@github.com wrote:

> @alexanderkjeldaas https://github.com/alexanderkjeldaas Our bootstrap
> tools are fixed binaries downloaded from nixos.org. What would be gained
> by breaking purity and using binaries from the host system?
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2131#issuecomment-39755598
> .
