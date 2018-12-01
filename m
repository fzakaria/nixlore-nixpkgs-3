From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] loop: init at unstable-2018-10-02
Date: Sat, 01 Dec 2018 21:20:11 +0000
Message-ID: <51327.rc238076923@nixpkgs.nixlore.dev>
In-Reply-To: <51327.patch.dc9bb48a7367@nixpkgs.nixlore.dev>
References: <51327@nixpkgs.nixlore.dev> <51327.patch.dc9bb48a7367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51327#discussion_r238076923
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/loop/default.nix b/pkgs/tools/misc/loop/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  cargoSha256 = "1ccf8dkswwdbwf9diy0l4vc4i2g05ynhi3w1jg3b2ldrvj0j9m9s";
> +
> +  cargoPatches = [ ./fix_cargo_toml.patch ./fix_cargo_lock.patch ]; # Cargo.lock and Cargo.toml are not aligned
> +
> +  meta = with stdenv.lib; {
> +    description = "UNIX's missing `loop` command";
> +    homepage = "https://github.com/Miserlou/Loop";

Nix supports URI type, so the preferred way to write this is:
```suggestion
    homepage = https://github.com/Miserlou/Loop;
```
