From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider striping and omitting DWARF in Go packages
Date: Sun, 17 Apr 2016 22:20:28 +0000
Message-ID: <14791.c211123813@nixpkgs.nixlore.dev>
In-Reply-To: <14791@nixpkgs.nixlore.dev>
References: <14791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14791#issuecomment-211123813
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `-w`, that _should_ just strip the debugging symbols, leaving enough for readable panic info. Also, we shouldn't forget to do this when building `go` itself (e.g. `go build -ldflags="-s -w" cmd/go`), which supposedly can drop the size down to ~9.0MB from ~12.5MB.
