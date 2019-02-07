From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed printing to stdout: Broken pipe (os error 32)'
Date: Thu, 07 Feb 2019 19:09:54 +0000
Message-ID: <55353.c461557209@nixpkgs.nixlore.dev>
In-Reply-To: <55353@nixpkgs.nixlore.dev>
References: <55353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55353#issuecomment-461557209
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug should probably be filed on https://github.com/bennofs/nix-index but as a stop-gap
you can use
```
nix-locate sl  | { head -n 1; >/dev/null; }
```
