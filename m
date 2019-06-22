From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: 0.26.1 -> 0.27.0
Date: Sat, 22 Jun 2019 19:49:49 +0000
Message-ID: <63532.c504693571@nixpkgs.nixlore.dev>
In-Reply-To: <63532@nixpkgs.nixlore.dev>
References: <63532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63532#issuecomment-504693571
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit 

> I suggest moving the bazelrc into $out/etc or $out/share. It feels a bit odd to have it at the top-level of $out.

Done. You are right. I used `$out/etc`, to match with default bazel which looks for the file in `/etc`.

> Also, aren't you missing test and run?

The bazel docs says that `test` and `run` options "Inherits all options from build.", so I think we are good. I actually tested with `bazel test` and it works (but not tested with `bazel run`).
