From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnunet: doesn't work without sudo
Date: Sat, 18 Jan 2020 23:25:07 +0000
Message-ID: <77573.c575947677@nixpkgs.nixlore.dev>
In-Reply-To: <77573@nixpkgs.nixlore.dev>
References: <77573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77573#issuecomment-575947677
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seems some path to `/build` gets baked into the binary, and creating a folder in there as non-root during runtime obviously fails.

I propose comparing where this path comes from, and how it gets set in the guix package description: https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/gnunet.scm#n236 - we might just need to do something similar in nixpkgs.
