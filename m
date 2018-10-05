From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dateutils: 0.4.4 -> 0.4.5
Date: Fri, 05 Oct 2018 22:31:08 +0000
Message-ID: <47811.r162222803@nixpkgs.nixlore.dev>
In-Reply-To: <47811@nixpkgs.nixlore.dev>
References: <47811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47811#pullrequestreview-162222803
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Bad behaviour spotted with one of the tool:
```shell
$ datezone Europe/Berlin Australia/Sydney now 2014-06-30T05:00:00
dzone: Cannot use `Europe/Berlin', it does not appear to be a zonename
nor a date/time corresponding to the given input formats
dzone: Cannot use `Australia/Sydney', it does not appear to be a zonename
nor a date/time corresponding to the given input formats
2018-10-05T21:19:49+00:00
2014-06-30T05:00:00+00:00
```

It was already there before (I can reproduce) but let's use the chance and solve it.
I'll have a new PR ready soon.
