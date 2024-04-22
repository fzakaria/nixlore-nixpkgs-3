From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could an interrupted nixos-rebuild fail to release locks, preventing future rebuilds?
Date: Mon, 22 Apr 2024 20:18:51 +0000
Message-ID: <63183.c2070881045@nixpkgs.nixlore.dev>
In-Reply-To: <63183@nixpkgs.nixlore.dev>
References: <63183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63183#issuecomment-2070881045
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Triaging)

Closing, there's not much actionable here.

The underlying "problem" was that a given build for a given output was still running, despite the process asking the daemon for the build having been killed. The observation that the build was "hanging" comes from Nix not being able to attach to the log of a currently running build.

Unless there was an unrelated bug to this, and a build was actually stuck, restarting only led to some builds needing to be started from scratch again.

And yes, restarting the daemon that way is the correct way.
