From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to package Manager.io
Date: Mon, 13 May 2024 23:50:47 +0000
Message-ID: <30926.c2109014180@nixpkgs.nixlore.dev>
In-Reply-To: <30926@nixpkgs.nixlore.dev>
References: <30926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30926#issuecomment-2109014180
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use this command from the `patchelf` (`nix-shell -p patchelf`) package to determine what dependencies are needed by the binary. (Upstreams occasionally don't list some libraries assumed to be available on all machines):
```
patchelf --print-needed path/to/binary/in-extracted/manager
```

Sorry if I'm misunderstanding.

Edit: For more tips on packaging binaries, check out [this wiki page](https://wiki.nixos.org/wiki/Packaging/Binaries).
