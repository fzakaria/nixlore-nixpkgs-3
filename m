From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Leiningen depends unnecessarily on Clojure
Date: Thu, 30 Oct 2014 13:39:39 +0000
Message-ID: <4732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4732
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restating my comment from #4720:

Clojure is not needed as a dependency for Leiningen.  

Currently, in common usage outside of the Nix ecosystem, Leiningen itself is used to download and install the Clojure jar along with any other project dependencies into the user's `$HOME/.m2` directory.  AFAIK, Leiningen is a shell script along with a standalone jar that only requires the JDK to run.  Installing Clojure separately is unnecessary, as Leiningen will do it for you the first time you invoke `lein repl`, `lein run`, or other such commands.

The current Leiningen expression works fine, but installs a copy of the Clojure jar which isn't needed for a normal Leiningen-based workflow.  I have a local version of the Leiningen expression with the Clojure dependency stripped out that builds without a hitch, and seems to work just fine on NixOS and Linux + Nix.

Any further insight on this?

CC: @the-kenny

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4732
