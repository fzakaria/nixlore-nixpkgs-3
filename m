From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: init at 1.5.2
Date: Sun, 20 May 2018 08:27:56 +0000
Message-ID: <40575.c390465860@nixpkgs.nixlore.dev>
In-Reply-To: <40575@nixpkgs.nixlore.dev>
References: <40575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40575#issuecomment-390465860
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That said, I'm still stuck on something new and specific to Nix: the path to zlib is not propagated because the build script for curl-sys doesn't use pkg-config for zlib. This means we should probably add an extra parameter such as `extraLinkFlags` to `buildRustCrate`, so that `default-crate-overrides.nix` would look like:

```
  curl-sys = attrs: {
    buildInputs = [ pkgconfig zlib ];
    propagatedBuildInputs = [ curl ];
    extraLinkFlags = ["-L${zlib.out}/lib"];
  };
```
