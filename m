From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: fix binutils path on Darwin
Date: Sat, 12 May 2018 15:20:47 +0000
Message-ID: <40360.c388562214@nixpkgs.nixlore.dev>
In-Reply-To: <40360@nixpkgs.nixlore.dev>
References: <40360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40360#issuecomment-388562214
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok: we are probably missing ```which``` in that.

This works for me at least:
```
nix-shell --pure -p which  '<nixpkgs>' --run 'which otool'
nix-shell --pure -p which  '<nixpkgs>' --run 'which install_name_tool'
```
