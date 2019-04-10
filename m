From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-screenshot: init at 4.1.8
Date: Wed, 10 Apr 2019 03:19:07 +0000
Message-ID: <59242.r224743896@nixpkgs.nixlore.dev>
In-Reply-To: <59242@nixpkgs.nixlore.dev>
References: <59242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59242#pullrequestreview-224743896
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's `/usr/bin/deepin-screenshot` in the dbus service and I think we should hardcode
everything in the `.desktop` file because it wants to use `deepin-turbo-invoker`.

```
Exec=deepin-turbo-invoker --type=dtkwidget deepin-screenshot --icon
```

##### Note: the desktop file has multiple actions
