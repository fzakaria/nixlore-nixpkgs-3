From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkg: no space left on devace
Date: Fri, 08 Jan 2016 16:34:32 +0000
Message-ID: <12240.c170049023@nixpkgs.nixlore.dev>
In-Reply-To: <12240@nixpkgs.nixlore.dev>
References: <12240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12240#issuecomment-170049023
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have a script called empty-trash which i run as root.  it cleans up all old generations so use carefully

```
#!/usr/bin/env bash
nix-env --delete-generations old
nix-collect-garbage
nix-collect-garbage -d
nix-store --gc --print-dead
```
