From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling linux_latest fails with 'crossDrv' missing.
Date: Tue, 28 Mar 2017 13:45:02 +0000
Message-ID: <24388.c289774237@nixpkgs.nixlore.dev>
In-Reply-To: <24388@nixpkgs.nixlore.dev>
References: <24388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24388#issuecomment-289774237
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomSmeets probably means changing [this line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/generic.nix#L74) (from your original error message) from

```
inherit (kernel.crossDrv) src patches preUnpack;
```

to

```
inherit (kernel) src patches preUnpack;
```
