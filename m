From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/acme: switch to lego and support DNS challenge
Date: Thu, 07 Nov 2019 10:04:20 +0000
Message-ID: <63613.c551010288@nixpkgs.nixlore.dev>
In-Reply-To: <63613@nixpkgs.nixlore.dev>
References: <63613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63613#issuecomment-551010288
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @wizeman making it a new module and then marking the original as deprecated seems like a reasonable thing to do, but I would suggest only doing it, if we cannot make the current module backwards compatible (which should be possible, right?).
> 
> No, it will not be possible to make it fully backwards-compatible, because lego does not provide some options, for example using a seperate webdir per domain with the HTTP challenge and multi-domain certs.

For some reason I just remember both of these things being part of lego as is, but I might remember wrong. 

But can't this be fixed using the following ways?

1. Run a command pr. domain which requires a separate web dir, instead of running a single command.
2. Post commands which combines the certs into a single certificate?
