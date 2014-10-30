From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install clojure and leiningen into the same environment
Date: Thu, 30 Oct 2014 13:15:56 +0000
Message-ID: <4720.c61089037@nixpkgs.nixlore.dev>
In-Reply-To: <4720@nixpkgs.nixlore.dev>
References: <4720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4720#issuecomment-61089037
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, Clojure shouldn't even be a dependency for Leiningen, as it is in the current expression.  

In common usage outside the Nix ecosystem, Leiningen itself is used to download and install the Clojure jar along with any other project dependencies into a user's `$HOME/.m2` directory.  AFAIK, Leiningen is a shell script along with a standalone jar that only requires the JDK to run.  Installing Clojure separately is unnecessary, as Leiningen will do it for you the first time you invoke `lein repl`, `lein run`, or other such commands.

I have a local version of the Leiningen expression with the Clojure dependency stripped out and it seems to work just fine.

I'll open discussion about this in a separate issue to see if there is any reason for the Leiningen expression to include Clojure as a dependency, but otherwise I think it can be safely removed.
