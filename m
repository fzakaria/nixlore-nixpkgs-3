From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Feature/no more haskell libs
Date: Thu, 19 Jul 2018 03:22:14 +0000
Message-ID: <43713.c406142395@nixpkgs.nixlore.dev>
In-Reply-To: <43713@nixpkgs.nixlore.dev>
References: <43713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43713#issuecomment-406142395
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @angerman At what point (setup or build) & on what platform (linux or darwin) are you hitting ARG_MAX?

@matthewbauer I'm not him but I can tell you my case: When building `intray-web-server` (a Haskell program with many deps) on Linux with musl (https://github.com/NixOS/nixpkgs/issues/43795). That creates 2500 `-L` flags.
