From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "bad substitution" error on darwin
Date: Sat, 26 Oct 2019 11:57:12 +0000
Message-ID: <71625.c546596208@nixpkgs.nixlore.dev>
In-Reply-To: <71625@nixpkgs.nixlore.dev>
References: <71625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71625#issuecomment-546596208
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix should use bashInteractive from Nixpkgs. I suspect it's hitting some error and falling back here:

https://github.com/NixOS/nix/blob/7c74f075f4a7274ad38c90085cc269a19a977438/src/nix-build/nix-build.cc#L357
