From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sat, 28 Jul 2018 06:18:28 +0000
Message-ID: <43795.c408586200@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-408586200
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer 

> We pretty much need to support both in Nixpkgs. I can see some of the benefits of always building statically but I think the advantages to shared linking is much greater.

Could you (re)explain what those are? I can see:

* O(1) disk space usage rather than O(N) where N = number of executables that depend on a shared set of libraries (although as @nh2 that's not quite true in practice due to dead-code elimination).
* O(1) memory usage rather than O(M) where M = number of executables currently loaded in memory, assuming said executables all share the same set of libraries.

Are there others?
