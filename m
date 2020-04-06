From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] effitask: init at 1.4.0
Date: Mon, 06 Apr 2020 20:03:30 +0000
Message-ID: <84291.c610007866@nixpkgs.nixlore.dev>
In-Reply-To: <84291@nixpkgs.nixlore.dev>
References: <84291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84291#issuecomment-610007866
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Emantor thanks for your effort to test this!

That is strange. The hash is correct when i build it using `nix-env -f ~/code/nixpkgs -i effitask`.

```
installing
hash mismatch in fixed-output derivation '/nix/store/5yvbxh2q627ppk5jvwfk7gpdjphpkv1y-effitask-1.4.0-vendor.tar.gz':
  wanted: sha256:0000000000000000000000000000000000000000000000000000
  got:    sha256:1crp43577k6ggywmdrphnfa8q353shj7746q07bv2vgbj84qqnqn
cannot build derivation '/nix/store/wyxm09hv0vcm0q5vw5yb7a3g7h7x7yrd-effitask-1.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wyxm09hv0vcm0q5vw5yb7a3g7h7x7yrd-effitask-1.4.0.drv' failed
```

And don't get the error with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 84291"`.

```
...
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/davidak/.cache/nixpkgs-review/pr-84291/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
[2 built, 224 copied (1890.5 MiB), 485.3 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84291
1 package built:
effitask
```

What could be the difference here?
