From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure on GHC cross compiler for armv7a-android-prebuilt
Date: Fri, 22 Jun 2018 13:29:25 +0000
Message-ID: <42333.c399442535@nixpkgs.nixlore.dev>
In-Reply-To: <42333@nixpkgs.nixlore.dev>
References: <42333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42333#issuecomment-399442535
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be a GCC 4.8 vs 4.9 issue? The armv7 Android is built with an SDK on 4.8 in Nixpkgs while arm64 is using GCC 4.9. I'm going to try bumping the SDK for armv7 to see if that helps.

> adding triples to the llvm-targets is fine, I did however think we had armv7 in there already

I think the issue is that the prebuilt Android has its own thing with -androideabi at the end that I don't think was there.
