From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: simplify packaging
Date: Mon, 14 Mar 2016 15:22:39 +0000
Message-ID: <13848.c196366005@nixpkgs.nixlore.dev>
In-Reply-To: <13848@nixpkgs.nixlore.dev>
References: <13848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13848#issuecomment-196366005
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a `curl` with a closure size of 378 MiB rather than 55 MiB is not a good thing IMHO. We're trying to reduce closure sizes, and this would kind of negate that. So I'm :-1: on changing `curlFull` to `curl`.

We could mark `curl` as low priority so that `nix-env -i curl` will install `curlFull`, but I'm not sure even that is desirable - users expect curl to be a small utility, to a 1/3 GiB monstrosity.
