From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.assimulo: init at 3.0 [WIP] [Help needed]
Date: Sat, 09 Feb 2019 06:18:35 +0000
Message-ID: <55408.c462018073@nixpkgs.nixlore.dev>
In-Reply-To: <55408@nixpkgs.nixlore.dev>
References: <55408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55408#issuecomment-462018073
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I would. However, I had a few issues with that when I tried:

- Assimulo wants static versions of the libraries. I wasn't sure how to get a static version of openblas.
- Assimulo expects to find `liblapack.a`, that's hard-coded, as far as I can see. Perhaps removing that with a patch could help.

Given both of these issues, I thought why not just use libblas.a and liblapack.a as they are available. Is there something wrong with them?
