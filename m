From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: set certificate location
Date: Tue, 02 Jun 2015 18:38:01 +0000
Message-ID: <8121.c108048136@nixpkgs.nixlore.dev>
In-Reply-To: <8121@nixpkgs.nixlore.dev>
References: <8121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8121#issuecomment-108048136
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with the tarball approach is that very few people can update it
since there isn't an ideal spot for just any committer to put tarballs.
This leads to cacert chain stagnation. I would hope that by adding a
blocking test case we could at least light a fire so that a committer will
attempt to put it out.

On Tue, Jun 2, 2015, 11:34 William Kennington william@wkennington.com
wrote:

> They should be doing this as well. Again, the biggest downside is that
> cacert updates will now trigger mass rebuilds if you add this kind of
> change to something like openssl (nss already handles this internally and
> it's the source of cacerts).
> 
> Maybe it would be useful to move the current cacert implementation to
> something called cacert-generator, and make all ssl libraries depend on a
> static tarball created from this generator like how bootstrap tools works.
> Then, have a test case which fails if the generated files are different
> from the tarballd ones.
> 
> On Tue, Jun 2, 2015, 11:25 Vladimír Čunát notifications@github.com
> wrote:
> 
> > Is gnutls case different from openssl and other cert users? I would
> > expect same or similar handling.
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/8121#issuecomment-108044047.
