From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Sun, 21 Sep 2014 14:38:43 +0000
Message-ID: <2281.c56300636@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-56300636
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the custom date command can probably be dropped.  it was added before the
libfaketime worked properly I think.

On Sun, Sep 21, 2014 at 4:37 PM, Alexander Kjeldaas ak@formalprivacy.com
wrote:

> **DATE** is a 90% solution for all the binaries that include the build
> time stamp.
>
> libfaketime messes with the build system, for example when make tries to
> compare timestamps when stat()ing files.  so it is a bigger hammer.
>
> On Sun, Sep 21, 2014 at 11:32 AM, Vladimír Čunát <notifications@github.com
>
> > wrote:
> >
> > I can see no better way than patching those packages individually.
> >
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-56293833.
