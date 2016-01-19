From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 14:14:50 +0000
Message-ID: <12474.c172865346@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172865346
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I'm purposely not implementing the full feature set of coreutils env, because I'd like to ensure it's unusable for anything but its sole intended use case: shebangs.
It's unavoidable to use it for shell scripts (even if just to invoke nix-shell or bash), and that's the only case that won't use it from PATH. This program will never make its way into PATH, so shouldn't break compatibility with anything existing.
