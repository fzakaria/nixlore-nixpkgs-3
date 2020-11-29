From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Sun, 29 Nov 2020 22:10:15 +0000
Message-ID: <55276.c735465873@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-735465873
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what you're saying is if we'd patch glibc to also discover other nss modules from a "mutable" `/run/glibc-nss-modules/` (or similar), like we have for opengl drivers, even if built with another glibc version, the `dlsym` abstraction should be stable enough?

I'm no fan of just adding it into `LD_LIBRARY_PATH` globally, as this won't necessarily update for all new processes.
