From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: protobuf depends on C++ compiler
Date: Thu, 09 Apr 2020 15:40:59 +0000
Message-ID: <73919.c611597862@nixpkgs.nixlore.dev>
In-Reply-To: <73919@nixpkgs.nixlore.dev>
References: <73919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73919#issuecomment-611597862
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, on my system, I have protobuf in my store and:

```
$ nix-store -q --references /nix/store/n5h11njhx44x4hrl8zy4gbyq6z05i4sm-protobuf-3.7.1/ /nix/store/n687v0mblbkk0qi4lnw0vzbn01p5z2ln-protobuf-3.8.0/
/nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30
/nix/store/jy89v2q2zv074mvw91jgqcvkmk7yqx69-gcc-9.3.0-lib
/nix/store/zsr1dksfh97yvb49k3rni00q5lppd9pd-zlib-1.2.11
/nix/store/n5h11njhx44x4hrl8zy4gbyq6z05i4sm-protobuf-3.7.1
/nix/store/n687v0mblbkk0qi4lnw0vzbn01p5z2ln-protobuf-3.8.0
```

gcc-lib is there but I don't think that's as bad as having clang there right?
