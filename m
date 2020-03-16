From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: allow caller to override CARGO_HTTP_CAINFO
Date: Mon, 16 Mar 2020 21:16:10 +0000
Message-ID: <82496.c599761984@nixpkgs.nixlore.dev>
In-Reply-To: <82496@nixpkgs.nixlore.dev>
References: <82496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82496#issuecomment-599761984
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, and actually it's actually included there already. Based on the history I'm pretty sure this is all from the time before `cacert` automatically set `SSL_CERT_FILE` for you when it's included in a build environment.

https://github.com/NixOS/nixpkgs/blob/cad87836accd1e3a2d50b7e9ee63abccfef831f6/pkgs/build-support/rust/default.nix#L79

There are a few places where cargo/rust are used directly but other than possibly having to add cacert to those we should be able to get rid of it in the cargo wrapper.
