From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go-ipfs can't get a MIME type list
Date: Sun, 20 Jan 2019 10:19:34 +0000
Message-ID: <53550.c455853831@nixpkgs.nixlore.dev>
In-Reply-To: <53550@nixpkgs.nixlore.dev>
References: <53550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53550#issuecomment-455853831
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I double-checked my notes and `go-ipfs`'s source code and I found out two things:

The first thing is that the source code I was looking at was from an ancient version of `go-ipfs`. The current version no longer includes code regarding MIME type detection by itself.

The second thing is that the current version instead [calls](https://github.com/ipfs/go-ipfs/blob/de0bbb00e224b2a597eeccdc72b8cd49dc2ca10f/core/corehttp/gateway_handler.go#L375) the standard library function `http.ServeContent`, which [uses](https://github.com/golang/go/blob/5538a9a34fc4e395967c0233aab5bdde0cebbf9b/src/net/http/fs.go#L194) `mime.TypeByExtension` internally to detect the MIME type of a given file name. So, in conclusion, `go-ipfs` still uses  `mime.TypeByExtension` for MIME type detection.

Also, `go-ipfs` correctly assigns MIME types after I manually create `/etc/mime.types` (which is the current work-around for me). The set of strings in the executable extracted by `strings` exactly matches the hard-coded locations of `mime.types`, so I think we are looking at the correct function.
