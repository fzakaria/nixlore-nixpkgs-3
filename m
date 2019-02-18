From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.50 -> 0.54.0
Date: Mon, 18 Feb 2019 17:36:44 +0000
Message-ID: <55915.c464822666@nixpkgs.nixlore.dev>
In-Reply-To: <55915@nixpkgs.nixlore.dev>
References: <55915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55915#issuecomment-464822666
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built the package on my macOS machine and it built and worked, though it wouldn't work with the two manually added packages removed and `subPackages = [ "." ];` added to `default.nix`. According to the [issue](https://github.com/adisbladis/vgo2nix/issues/14) I opened:

> What I _think_ is going on here has to do with the upstream use of the `replace` directive in go.mod: https://github.com/gohugoio/hugo/blob/v0.54.0/go.mod#L64.
> `inflect` removed their dependency on `envy`, but `replace` pulls in a version of `inflect` that still depends on `envy`.

Not really sure what to make of the build errors on `aarch64` and `darwin`.
