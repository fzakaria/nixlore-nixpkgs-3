From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/debug.nix overhaul
Date: Tue, 03 Apr 2018 11:15:56 +0000
Message-ID: <38368.rc178789214@nixpkgs.nixlore.dev>
In-Reply-To: <38368.rc178786115@nixpkgs.nixlore.dev>
References: <38368@nixpkgs.nixlore.dev> <38368.rc178786115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38368#discussion_r178789214
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/debug.nix b/lib/debug.nix
> @@ -56,19 +56,25 @@ rec {
>    traceShowVal = x: trace (showVal x) x;
>    traceShowValMarked = str: x: trace (str + showVal x) x;
>    attrNamesToStr = a: lib.concatStringsSep "; " (map (x: "${x}=") (attrNames a));
> -  showVal = x:

`showVal` displays the value with one layer of depth. `traceValSeqN 1` does the same, `traceValSeqN 2` does the same for a depth of two layers and so forth.

To be fair, the display is different, but I don’t think there is any information in `showVal` that cannot be seen in the output of `traceValSeqN`.
