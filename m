From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter-xfixes: make systemd user unit enabled when module is
Date: Thu, 13 Sep 2018 09:28:04 +0000
Message-ID: <46596.c420943591@nixpkgs.nixlore.dev>
In-Reply-To: <46596@nixpkgs.nixlore.dev>
References: <46596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46596#issuecomment-420943591
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But how? This option defaults to true.

Wouldn't something like this work?
```ini
wantedBy = [ "graphical-session.target" ];
partOf = [ "graphical-session.target" ];
```
