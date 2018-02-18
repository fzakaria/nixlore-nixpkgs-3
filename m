From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clojure doesn't list all dependencies on classpath
Date: Sun, 18 Feb 2018 21:48:51 +0000
Message-ID: <35136.c366550873@nixpkgs.nixlore.dev>
In-Reply-To: <35136@nixpkgs.nixlore.dev>
References: <35136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35136#issuecomment-366550873
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to get to a minimal reproducible case for this, to put into a tools.deps ticket.
The weird thing is, that your stack trace says `java.lang.ClassNotFoundException: com.google.javascript.jscomp.CompilerOptions`. Might this be some issue with a common dependency of google-closure-compiler and data.json?

Personally, I'd also be interested in how, this thing I've been working on, [dwn](https://github.com/webnf/dwn) handles this resolution. Unfortunately, it doesn't have a deps.edn reader, right now ...
