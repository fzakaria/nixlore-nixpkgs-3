From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS services: When to have a package option
Date: Sat, 17 Nov 2018 11:20:34 +0000
Message-ID: <50476.c439609279@nixpkgs.nixlore.dev>
In-Reply-To: <50476@nixpkgs.nixlore.dev>
References: <50476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50476#issuecomment-439609279
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried benchmarking with [this commit](https://github.com/NixOS/nixpkgs/commit/6e4cc76ce4197ed3b75fbcde449b2ee2ac03dad2).

The results are, for a removal of 19 `package = mkOption` arguments (got bored after that), for my configuration on my computer, all tested with `time nixos-rebuild -I nixpkgs=../prog/nixpkgs build && time nixos-rebuild -I nixpkgs=../prog/nixpkgs build` after the actual build was already complete, to warm up the disk cache:
 * Before, `9.47s user 0.68s system 133% cpu 7.599 total`
 * After, `9.11s user 0.56s system 135% cpu 7.118 total`

I also removed `package` lines that might be useful, given I didn't care about having an actually useful nixpkgs in the end, just to benchmark removal of a few options. Feel free to remove more options on top of that commit and to bench again on your side :)

Special mention for `hadoop`, that has a `package` argument that's never used (at least in its file, and whose removal did not to cause an evaluation error).
