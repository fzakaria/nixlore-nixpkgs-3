From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression in clang 8 package with regards to -cc1as parameters
Date: Wed, 15 May 2019 14:26:26 +0000
Message-ID: <61501.c492677750@nixpkgs.nixlore.dev>
In-Reply-To: <61501@nixpkgs.nixlore.dev>
References: <61501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61501#issuecomment-492677750
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to dump what flags zig is passing? I tried doing this with plain clang, and it seems to work as expected:

```
touch a.s
nix run -f https://github.com/NixOS/nixpkgs-channels/archive/190727db4ea.tar.gz llvmPackages_8.clang-unwrapped -c clang -cc1as -triple x86_64-unknown-linux-gnu a.s
```
