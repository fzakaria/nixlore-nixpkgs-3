From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensm: 3.3.20 -> 3.3.21
Date: Mon, 08 Oct 2018 19:05:12 +0000
Message-ID: <47732.rc223468109@nixpkgs.nixlore.dev>
In-Reply-To: <47732.patch.e6c947ad7065@nixpkgs.nixlore.dev>
References: <47732@nixpkgs.nixlore.dev> <47732.patch.e6c947ad7065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47732#discussion_r223468109
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensm/default.nix b/pkgs/tools/networking/opensm/default.nix
> @@ -16,6 +17,8 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = "bash ./autogen.sh";

Not sure if this might be a source of problems but this could be simpler:
```rust
preConfigure = "./autogen.sh"
```

Let it be run in the current build env (sandboxed) with the current shell.
