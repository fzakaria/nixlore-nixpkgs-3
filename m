From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Fri, 31 Jan 2020 15:52:37 +0000
Message-ID: <78810.c580789157@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-580789157
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > ```
> > >    expected: "sr-Latn"
> > >         got: "sr"
> > > ```
> > 
> > 
> > Could this be leakage from your environment into the test environment? What is your `i18n.defaultLocale`?
> 
> No, this output is from the NixOS test you wrote.

On further investigation, it appears to be a bug in the Mastodon test which happens rarely due to the use of randomization in the test. I'll report it upstream.
