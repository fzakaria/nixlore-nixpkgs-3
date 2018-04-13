From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: More intelligent sierra hack
Date: Fri, 13 Apr 2018 16:49:35 +0000
Message-ID: <38881.c381195363@nixpkgs.nixlore.dev>
In-Reply-To: <38881@nixpkgs.nixlore.dev>
References: <38881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38881#issuecomment-381195363
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be a wild suggestion, but Bash gets pretty unwieldy for nontrivial logic like this. We can't really write it in a nicer scripting language because it's part of the bootstrap, but would writing it in C be awful? I'm just thinking of all the awkward substitution and stringly typed crap that Bash carries with it, and writing this amount of cleverness in a horribly error-prone language (not that C isn't, but the errors are a little different and at least we ostensibly have some really basic type safety with it). Or even modern C++, which is generally somewhat memory safe and isn't always awful to write...

Anyway just an idea 😄
