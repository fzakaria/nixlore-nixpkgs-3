From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues starting gnome-keyring outside MATE or GNOME
Date: Sun, 25 Aug 2019 18:41:18 +0000
Message-ID: <61539.c524653963@nixpkgs.nixlore.dev>
In-Reply-To: <61539@nixpkgs.nixlore.dev>
References: <61539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61539#issuecomment-524653963
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnome-keyring is started through xdg autostarts, they have the following key in them
```
OnlyShowIn=GNOME;Unity;MATE;
```

Because of that, they will only be autostarted in those desktop environments.
Additionally, your session manager needs to support this specification.
