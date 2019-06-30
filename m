From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-editor: init at 1.2.9.1
Date: Sun, 30 Jun 2019 22:36:42 +0000
Message-ID: <63845.c507073072@nixpkgs.nixlore.dev>
In-Reply-To: <63845@nixpkgs.nixlore.dev>
References: <63845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63845#issuecomment-507073072
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I can never get these applications to draw when installed with `nix-env`.

Usually get this in the logs
```
"dtkwidget2" can not find qm files
"deepin-editor" can not find qm files
```

Seeing that coming from within `dtkwidget` https://github.com/linuxdeepin/dtkwidget/blob/b1308c8ac3fbf42a1c9204dc07967979bce461cc/src/widgets/dapplication.cpp#L289

So I'm guessing (didn't even read the code) there's some global way of getting translations for each project
that, if not found, doesn't draw the application?
