From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Tue, 30 Oct 2018 04:45:09 +0000
Message-ID: <20649.c434170389@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-434170389
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a quick prototype, I made a [julia FHS](https://gist.github.com/tbenst/2d68b9fb6a55e6ff81205998bbd5bc33) and validated that the (manually downloaded) binaries at https://julialang.org/downloads/ work just fine, and succeed in installing packages with Pkg3. Still learning how to package with nix.

I think one interesting approach is to use nix to manage the `~/.julia/environments/v1.0/Manifest.toml` file. This contains entries like:
```
[[JSON]]
deps = ["Dates", "Distributed", "Mmap", "Sockets", "Test", "Unicode"]
git-tree-sha1 = "fec8e4d433072731466d37ed0061b3ba7f70eeb9"
uuid = "682c06a0-de6a-54ab-a142-c8b1cf79cde6"
version = "0.19.0"
```

which is very nix-like in spirit. Since Julia does JIT compiling and using Pkg during an interactive session is convenient, I think we want to keep language packages in ~/.julia. Is there a way to make a nix package that is based on a FHS?
