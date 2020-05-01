From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radare2 with Ghidra
Date: Fri, 01 May 2020 10:37:02 +0000
Message-ID: <86448.c622337145@nixpkgs.nixlore.dev>
In-Reply-To: <86448@nixpkgs.nixlore.dev>
References: <86448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86448#issuecomment-622337145
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating a proper nixpkgs requires some patching though:

```
$ r2 -H R2_LIBR_PLUGINS
/nix/store/fgiv9xh85yj26vyq4f8lp51fnbm6a7n0-radare2-4.3.1/lib/radare2/4.3.1
$ r2 -H R2_USER_PLUGINS
/home/joerg/.local/share/radare2/plugins
```

Ideally `radare2` would accept environment variables to load plugins from.
