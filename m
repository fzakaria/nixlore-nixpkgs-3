From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] More conservative SCC tagging for Haskell libraries
Date: Mon, 27 Aug 2018 22:31:12 +0000
Message-ID: <45677.r149908672@nixpkgs.nixlore.dev>
In-Reply-To: <45677@nixpkgs.nixlore.dev>
References: <45677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45677#pullrequestreview-149908672
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is the right default.

When the package you're working on is slow you probably want to profile it by entering a nix-shell that brings all the dependencies into scope. Then you probably want to see a detailed profiling report of all the functions in your package so you can spot where time is being spent. So you'll probably use `all-functions`. However you probably don't care about the inner workings of your dependencies. You just want to see how much time is being spent in the functions you call from your dependencies. So I think for dependencies the proposed `exported-functions` makes the most sense.

Reviewed-by: basvandijk <basvandijk@users.noreply.github.com>
