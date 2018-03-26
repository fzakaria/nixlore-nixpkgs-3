From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Explicitly account for current limitations of RISC-V kernels
Date: Mon, 26 Mar 2018 17:05:47 +0000
Message-ID: <37803.c376239371@nixpkgs.nixlore.dev>
In-Reply-To: <37803@nixpkgs.nixlore.dev>
References: <37803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37803#issuecomment-376239371
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm so hehe there's two things I mentioned on IRC, and I now see they were in direct conflict:

1. It's better not to push local package problems into global `lib/systems.nix`
2. It's better to (edit) ~~allow~~ *dis*allow negative reasoning in arbitrary packages

Maybe it would be a good idea to do a `meta.__badPlatforms` so `meta.platforms` stays "good" and "open world friendly" but we still keep local concerns local?

Everything else looks great!
