From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Tue, 26 Sep 2017 15:00:16 +0000
Message-ID: <9682.c332227201@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-332227201
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jb55 How do you deal with the situation when your default.nix and shell.nix won't match and cannot match because the "building" of something is separate from the development environment of the same thing. For example some tools are only needed during dev, and not during build. And in other cases, I only need a `shell.nix` and not a `default.nix` because the thing I'm developing isn't intended to be a nix deployable package?

My default.nix just takes a single variable: nixpkgs. That way
everything remains consistent in the build and in the shell. Here's an
example from one of my projects:

https://gist.github.com/jb55/6e93156ca7fe90a36bb08df0408446a3

I'm being kind of sloppy with the buildInputs here, could be cleaned up a bit.
