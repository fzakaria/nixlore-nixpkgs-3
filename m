From: "micxjo" <micxjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opam missing 'unzip' runtime dependency
Date: Wed, 06 Apr 2016 15:13:24 +0000
Message-ID: <14466.c206420723@nixpkgs.nixlore.dev>
In-Reply-To: <14466@nixpkgs.nixlore.dev>
References: <14466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14466#issuecomment-206420723
X-GitHub-Login: micxjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A runtime dependency on ocaml isn't necessary if your use case is to let opam itself compile and manage your ocaml, e.g.:

```
$ nix-shell --pure -p gnumake gcc unzip curl opam
$ opam init --comp=4.04.0+trunk
$ eval `opam config env`
$ ocaml -version
The OCaml toplevel, version 4.04.0+dev0-2016-02-18
```

works fine. Either `curl` or `wget` is always necessary, however.
