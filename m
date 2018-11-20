From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 -> 2.27+fixes, 2.28?
Date: Tue, 20 Nov 2018 03:47:02 +0000
Message-ID: <46890.c440127876@nixpkgs.nixlore.dev>
In-Reply-To: <46890@nixpkgs.nixlore.dev>
References: <46890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46890#issuecomment-440127876
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for bumping this without nothing useful to contribute for now; looking at the changes in glibc 2.28 it seems that some of the security issues are addressed by `getaddrinfo` being able to dynamically load system installed `libidn2` (via `dlopen`). With no notion of system installed libraries under Nix where / how would the programs linked against glibc locate the library?
