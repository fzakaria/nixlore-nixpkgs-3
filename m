From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Upstream Dependencies are Offline or Their Declared hash Differs from Actual hash
Date: Sat, 21 Nov 2015 13:46:45 +0000
Message-ID: <11177.c158642009@nixpkgs.nixlore.dev>
In-Reply-To: <11177@nixpkgs.nixlore.dev>
References: <11177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11177#issuecomment-158642009
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A citation from the manual:

```
It sometimes happens that the URL of the file changes, e.g., 
because servers are reorganised or no longer available. 
We then must update the call to fetchurl, e.g.,
```

Is there a way to add more then one fetch URL, so that when one of the servers is offline, then another URL is tried? If the hash of the downloadable file is already known, then if anonymity is discarded, it should not matter, which URL is used.

Second question is, is there some plugin mechanism so that for some type of network, for example, [Tor](https://www.torproject.org/) or [GNUnet](https://gnunet.org/) or [whatever else](https://freenetproject.org/), the downloading of a pacakge could be delegated to some other application? The mechanism would be that first the URL is classified, a bit like files are classified to MIME types, and then according to the type of the URL the download task is handed over to a program that is able to handle the given type of URL. The URL might be even some [Magnet link](https://en.wikipedia.org/wiki/Magnet_URI_scheme).
