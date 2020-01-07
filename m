From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect to Nix store via SSH
Date: Tue, 07 Jan 2020 08:27:13 +0000
Message-ID: <76860.c571486149@nixpkgs.nixlore.dev>
In-Reply-To: <76860@nixpkgs.nixlore.dev>
References: <76860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76860#issuecomment-571486149
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. When running
```
nixos-rebuild switch --upgrade --option extra-binary-caches ssh://nix-ssh@server
```

store paths (for nix) are copied, but then client authentication somehow switches from publickey to keyboard-interactive (can be seen from journalctl)

```
copying path '/nix/store/6ibal5l8y78z2k24yiic6xvsrxq3yx6g-nix-2.3.1' from 'ssh://nix-ssh@server'...
building '/nix/store/9xjpxy3y98rri8zkcpcn7qisyc87czxd-nixos-rebuild.drv'...
building Nix...
building the system configuration...
error (ignored): cannot connect to 'nix-ssh@server'
error: cannot connect to 'nix-ssh@server'
```

Server is 19.09 (up-to-date), tested clients were 19.03 and 19.09
