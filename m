From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: Fix python stub template
Date: Fri, 16 Aug 2019 14:08:57 +0000
Message-ID: <66718.c522021975@nixpkgs.nixlore.dev>
In-Reply-To: <66718@nixpkgs.nixlore.dev>
References: <66718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66718#issuecomment-522021975
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notably, our tests didn’t catch that we introduced a broken path in the final bazel.

We were able to find it by letting bazel self-extract and then grepping over the extracted repository, which found it in the main bazel `.jar` file (which you can then check with `strings` from binutils).
This check needs to be added to our tests, no `/bin/env` should remain in the final bazel jar.

I can provide instructions on how to implement such a test.

cc @abbradar, this was originally introduced by https://github.com/NixOS/nixpkgs/pull/64903/files#diff-4746b81564a01e241a84d455575437e7R311 and slipped through review.
