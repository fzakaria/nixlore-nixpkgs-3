From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild pollutes current directory with "result" symlink
Date: Mon, 01 Feb 2016 14:33:37 +0000
Message-ID: <12665.c177995891@nixpkgs.nixlore.dev>
In-Reply-To: <12665@nixpkgs.nixlore.dev>
References: <12665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12665#issuecomment-177995891
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For cleanup purposes, this should be relatively safe -- though, probably run it once with echo instead of rm, just to be sure.

```
nix-store --gc --print-roots | awk '{print $1}' | grep /result$ | sudo xargs rm
```

It will, of course, also delete any `result` symlinks you might want to keep. But you knew that.
