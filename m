From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv crashes with scripts using luasocket
Date: Fri, 29 May 2020 02:27:21 +0000
Message-ID: <88584.c635719962@nixpkgs.nixlore.dev>
In-Reply-To: <88584@nixpkgs.nixlore.dev>
References: <88584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88584#issuecomment-635719962
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've been able to reproduce the problem using Arch Linux and luarocks by running:

```
pacman -S mpv luarocks base-devel
luarocks install luasocket --version=5.2
mpv /dev/null --script=/tmp/script.lua
```

I didn't have to set `LUA_PATH` nor `LUA_CPATH` because luasocket it is installed in the default location.

If I install the `lua52-socket` package instead of using luarocks, the script runs successfully. Now I'm going to compare both versions to see why is the luarocks versions failing.
