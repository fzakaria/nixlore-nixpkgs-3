From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Sun, 12 Jan 2020 22:17:56 +0000
Message-ID: <75561.c573463497@nixpkgs.nixlore.dev>
In-Reply-To: <75561@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#issuecomment-573463497
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm tempted to split ModelSim into its own package.

It's an interesting idea but I think it doesn't worth the effort and the risk of whatever issues users may encounter in the far future..

> Additionally, vsim works if I apply the following overlay: self: super: { libpng = super.libpng12; }. Is there a way to apply this to the multiPkgs of buildFHSUserEnv?

Why not package the whole derivation with `libpng12` instead of `libpng`?

> nix-prefetch-url produces the checksum added in the PR. nix-store --add however comes up with a different store path, I'm not sure what's up with that.

That's definitely peculiar and it's great you've summoned more reviewers who may be able to shed some light on this. Never the less, as long as we may end up stuck with this inconsistency, I think it's less intuitive to go along with `nix-prefetch-url` as the files are usually downloaded with the browser.. I wouldn't mind much if we'll go along with either of these options but perhaps at least specify a little bit better how to use either command. For example, I had no clue that `nix-prefetch-url` could be used with a `file://` schema. You see where I'm getting at @kwohlfahrt ?
