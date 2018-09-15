From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.apple_sdk: update to 10.13
Date: Sat, 15 Sep 2018 16:58:58 +0000
Message-ID: <46699.c421599412@nixpkgs.nixlore.dev>
In-Reply-To: <46699@nixpkgs.nixlore.dev>
References: <46699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46699#issuecomment-421599412
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, to answer your specific question: yes, there are two `CoreFoundation` packages and this SDK defines one of them. Basically, these SDKs have dubious licensing (even just for headers) and we'd rather not have our entire stdenv depend on them, since Hydra refuses to build things like that. Note that we're currently somewhat lax around this but making the entire stdenv depend on it would be a big step in the wrong direction IMO. At the same time, the publicly available `CoreFoundation` doesn't include all the stuff we need, so we do (occasionally) need to refer to the SDK version. To further complicate matters, you get all sorts of weird fun when you link against both versions of `CoreFoundation`, often transitively, so we have workarounds for that. It's been a constant pain in the ass, but it's mostly under control right now apart from forcing us to stay on an old SDK. The PR I just opened should allow us to finally advance but has changed lots of stuff so I want to keep an eye on it for a while.
