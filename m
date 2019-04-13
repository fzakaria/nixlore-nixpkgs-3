From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-screenshot: init at 4.1.8
Date: Sat, 13 Apr 2019 18:02:36 +0000
Message-ID: <59242.c482853764@nixpkgs.nixlore.dev>
In-Reply-To: <59242@nixpkgs.nixlore.dev>
References: <59242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59242#issuecomment-482853764
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had to add 
```
fixPath $out/bin/deepin-screenshot /usr/bin/deepin-screenshot src/dbusservice/com.deepin.Screenshot.service
```

Looks good, merging :+1: 

> I looked into other places in nixpkgs on how it's done, it seems for GTK applications where wrapGappsHook is used, we just add it to the wrapper already present anyhow.

We just suffixes `PATH` with a wrapper if you don't want to hardcode
