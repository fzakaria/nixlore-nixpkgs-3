From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Sun, 15 Jul 2018 20:23:13 +0000
Message-ID: <36842.c405115749@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-405115749
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about we split this up. Parts of this may be uncontroversial and can be merged. Other parts could then be discussed in focus.

We could start with just the command line stuff. Maybe the binary checks in particular. I imagine those might be uncontroversial since

- they are recommended in the current issue template and should be automated. They already are executed in an automated fashion by @r-ryantm and this is an opportunity to make that universal
- they don't duplicate any functionality. It would definitely not make any sense to spin up a VM for that. You could implement that functionality as part of the regular installChecks, but that would require an unnecessary rebuild of all packages every time a test is changed.
- no X functionality needed
- they provide clear value right now
- they make sense to implement in bash and little code is required in general

So we could start with that. After we're done with that, we can talk about other parts of this PR, in separation.

@grahamc @edolstra do you think that is a good idea?
@7c6f434c do you want to do that? If not, do you want me to do that?
