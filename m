From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Fri, 28 Jul 2017 18:55:42 +0000
Message-ID: <27657.c318735309@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318735309
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have optimized ld-wrapper even further, and the time to process your example went from 0.4 seconds in the previous revision of this pull request (or 1.6 seconds in the current `staging`) down to 0.1. The main factor was calling functions (`addToLibPath`, `addToLibs`, `addRPath`) for almost every argument: the functions executed in almost no time, but calling even an empty function with an argument has a cost. Not concatenating `"${params[@]}" ${extra[@]}` into `allParams` saved additional 10-15 milliseconds.
