From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jotta-cli: init at 0.6.18626
Date: Sun, 29 Sep 2019 16:25:28 +0000
Message-ID: <69326.c536317818@nixpkgs.nixlore.dev>
In-Reply-To: <69326@nixpkgs.nixlore.dev>
References: <69326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69326#issuecomment-536317818
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opted to ignore the systemd unit they ship. It seems really annoying to use as it runs as a separate user. Something like this in `~/.config/autostart/jottad.desktop` is probably better:
```
  [Desktop Entry]
  Name=Jottad
  Exec=systemd-run --user --unit=jottad jottad
```
