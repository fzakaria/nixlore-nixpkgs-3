From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM does not work
Date: Tue, 28 Jan 2020 20:58:57 +0000
Message-ID: <78286.c579452772@nixpkgs.nixlore.dev>
In-Reply-To: <78286@nixpkgs.nixlore.dev>
References: <78286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78286#issuecomment-579452772
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tammi 28 19:27:21 mats kernel: PM: Device 0000:00:1f.6 failed to suspend async: error -2

@MasseR check the output of
```
nix run nixos.pciutils --command lspci -k -nn -v -s 1f.6
```
