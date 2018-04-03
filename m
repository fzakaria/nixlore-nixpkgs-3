From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/debug.nix overhaul
Date: Tue, 03 Apr 2018 11:01:00 +0000
Message-ID: <38368.rc178786115@nixpkgs.nixlore.dev>
In-Reply-To: <38368.patch.0d3d0fdd50bf@nixpkgs.nixlore.dev>
References: <38368@nixpkgs.nixlore.dev> <38368.patch.0d3d0fdd50bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38368#discussion_r178786115
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/debug.nix b/lib/debug.nix
> @@ -56,19 +56,25 @@ rec {
>    traceShowVal = x: trace (showVal x) x;
>    traceShowValMarked = str: x: trace (str + showVal x) x;
>    attrNamesToStr = a: lib.concatStringsSep "; " (map (x: "${x}=") (attrNames a));
> -  showVal = x:

It isn't clear to me that traceSeqN is an improvement over showVal for this use case. Can you provide some examples of the two's output?
