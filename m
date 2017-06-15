From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-daemon: Add CPU and IO weight options
Date: Thu, 15 Jun 2017 15:26:28 +0000
Message-ID: <26520.c308772784@nixpkgs.nixlore.dev>
In-Reply-To: <26520@nixpkgs.nixlore.dev>
References: <26520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26520#issuecomment-308772784
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra So let's talk interfaces.

The reason I'd like to add the options is so people will know they exist, and because there already is a niceness option there. With reasonable defaults that becomes less important, but my first thought on seeing "Huh, nix-build is eating all my CPU time" was to look for options relating to nix-build, not systemd.

On the other hand, long-term it would be good if systemd is the first place people look. It just isn't the case yet, since we haven't had these tools for very long.

How would you feel if, as a compromise:
- I still add the option, with the same 20% default as in the current patch, but as an alias to the direct systemd option. I think it's too early to expect people to otherwise find it.
- Optionally, I can deprecate and later remove the niceness option.
