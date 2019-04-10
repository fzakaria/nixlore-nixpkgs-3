From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-screenshot: init at 4.1.8
Date: Wed, 10 Apr 2019 03:24:26 +0000
Message-ID: <59242.c481518554@nixpkgs.nixlore.dev>
In-Reply-To: <59242@nixpkgs.nixlore.dev>
References: <59242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59242#issuecomment-481518554
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also appears to fallback to `xdg-open` if it can't find the path to the `dde-file-manager`
* https://github.com/linuxdeepin/deepin-screenshot/blob/9f1df8504065bc1eaee8a4199d5372837c655000/src/mainwindow.cpp#L1012

I'm thinking about patching away it trying to use `dde-file-manager` completely.
I feel the behavior of `xdg-open` just makes more sense.
