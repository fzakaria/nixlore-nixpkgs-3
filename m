From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Wed, 10 Apr 2019 03:44:29 +0000
Message-ID: <58962.c481521588@nixpkgs.nixlore.dev>
In-Reply-To: <58962@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#issuecomment-481521588
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be nice to patch the path in the source before compiling.

I am not sure about patching the path xterm. Wouldn't this make xterm a dependency when it isn't? From the CHANGELOG:
```
* Command window program is now configurable in the debugging options dialog.
  You can enable/disable it, and you can use the terminal program of your 
  choice. The default is /usr/bin/xterm, as this should be fairly ubiquitous.
```

However, I have a bigger problem in that the absolute path to the terminal program and plugin directory is stored in `~/.config/codef00.com/edb.conf`:

![Screenshot_2019-04-10 Build software better, together(2)](https://user-images.githubusercontent.com/3696783/55849111-a346b000-5b79-11e9-954b-0bc7a4f356dd.png)
![Screenshot_2019-04-10 Build software better, together](https://user-images.githubusercontent.com/3696783/55849113-a3df4680-5b79-11e9-9f59-bd99382ee810.png)

If `edb.conf` doesn't exist, the file will be created and the patched values copied to it. otherwise they will be read directly from config file. This means that when the user updates packages and the path to the edb changes, it will continue to load plugins from the old path and will break after garbage collection:

![2019-04-10-102407_498x74_scrot](https://user-images.githubusercontent.com/3696783/55849982-d50d4600-5b7c-11e9-9ac5-ac0cb1b5d2f8.png)

The only workaround I can think of is to wrap the program with a command that checks `~/.config/codef00.com/edb.conf` for an absolute nix store path and then updates it to the correct nix store path.
