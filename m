From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clojure doesn't list all dependencies on classpath
Date: Sun, 18 Feb 2018 23:02:18 +0000
Message-ID: <35136.c366556286@nixpkgs.nixlore.dev>
In-Reply-To: <35136@nixpkgs.nixlore.dev>
References: <35136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35136#issuecomment-366556286
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the issue seems to be, that tools.deps always returns the empty vector, when asked for the dependencies of a jar: https://github.com/clojure/tools.deps.alpha/blob/6e3a59326b952ee19848d5508aefdb9575fc133a/src/main/clojure/clojure/tools/deps/alpha/extensions/local.clj#L37

Can you help me find the code path, by which this has worked on `1.9.0.273`, so that we can file a regression?
