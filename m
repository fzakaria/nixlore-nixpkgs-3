From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: set buildInputs in nix-shell env
Date: Wed, 20 Dec 2017 05:15:33 +0000
Message-ID: <32821.c352967015@nixpkgs.nixlore.dev>
In-Reply-To: <32821@nixpkgs.nixlore.dev>
References: <32821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32821#issuecomment-352967015
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> now that both cabal and stack read shell.nix?

Didn’t know about that, sounds like a horrible solution. Suddenly every build tool knows about every other build tool :worried:.




> This has come up before. Personally, I don't want system libraries to be found automatically. I want the necessary search paths to be configured with Cabal so that these paths are recorded in the generated package config files.

Since there’s now multiple people who independently requested picking up the shell environment, maybe it’s time to find a compromise that works for both use cases?
