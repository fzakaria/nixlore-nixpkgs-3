From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox tries to set itself as a default browser on every run
Date: Thu, 01 Aug 2019 21:46:49 +0000
Message-ID: <65679.c517469948@nixpkgs.nixlore.dev>
In-Reply-To: <65679@nixpkgs.nixlore.dev>
References: <65679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65679#issuecomment-517469948
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess they should be doing the same as for snap?
* https://dxr.mozilla.org/mozilla-central/rev/cb5734727c0a9d88e3e236a3e4a741a051509e0e/browser/components/shell/nsGNOMEShellService.cpp#188

In this case, I noticed that doing
```
optional cfg.gtkUsePortal "1";
```

will still return an empty list so it ends up doing
```
export GTK_USE_PORTAL=
```

By using `lib.mkIf` we can prevent that.
