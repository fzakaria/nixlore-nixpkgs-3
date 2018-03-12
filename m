From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: couchdb: build fails with erlang issue
Date: Mon, 12 Mar 2018 11:58:19 +0000
Message-ID: <36823.c372285780@nixpkgs.nixlore.dev>
In-Reply-To: <36823@nixpkgs.nixlore.dev>
References: <36823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36823#issuecomment-372285780
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reproducing this issue, I made a trivial change to `gtk-doc` (added `bash` to `nativeBuildInputs`, which doesn't really do anything relevant except change the derivation hash). That triggered a rebuild of `erlang` (among others), and now `couchdb` build succeeds. 

So this issue seems unrelated to `gtk-doc` and the commits mentioned above. 
It rather looks like some kind of non-determinism or hidden dependencies in `erlang` or further down its dependency chain.

`erlang` is one of those non-deterministic packages: A sandboxed forced rebuild (`nix-build --check`) results in 
```
error: derivation '/nix/store/hv9b4igl5rfz6r503blvmzjhmkc2wsna-erlang-19.3.6.4.drv'
may not be deterministic: output '/nix/store/3agdwfc2w9ch4mhria6l9f623yyj55hn-erlang-19.3.6.4' 
differs
```
