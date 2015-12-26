From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Sat, 26 Dec 2015 19:57:43 +0000
Message-ID: <11798.c167356682@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-167356682
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of my question that I perhaps didn't make suitably clear is why I'm running into this problem with this change: I don't understand what this change does that introduces the illegal `stdenv` reference. Perhaps that could suggest an easy way to adjust this approach of explicitly setting `PATH` as it seems like rather a good idea in general.

It seems like the right fix should be adjacent to the current state of the PR given that my original attempt of just using an explicit `@coreutils@` path in the `readlink` call addressed the motivating symptom without any noticeable adverse consequences.
