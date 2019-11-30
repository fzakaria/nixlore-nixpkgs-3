From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Sat, 30 Nov 2019 15:59:25 +0000
Message-ID: <71195.c559987339@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-559987339
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to build.

`-idirafter` on the musl include dir didn't work because the musl path was already a normal `-isystem`, and the deduplication logic ignored `-idirafter` in that case.

My mistake was to add `musl`/`musl.dev` to `buildInputs` of `rustc` in the first place.

I've pushed my WIP to https://github.com/nh2/nixpkgs/commit/70e7b4060c98a70d804e6185183c798b2213032e (part of my hacky `gtk3-static` branch for now).
