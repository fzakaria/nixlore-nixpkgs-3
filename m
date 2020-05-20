From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xpra: fails to attach on KDE Plasma
Date: Wed, 20 May 2020 09:44:48 +0000
Message-ID: <88035.c631366936@nixpkgs.nixlore.dev>
In-Reply-To: <88035@nixpkgs.nixlore.dev>
References: <88035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88035#issuecomment-631366936
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduced further to
```python
from xdg.Menu import MenuEntry

directory, d = 'kf5-unknown.directory', '/run/current-system/sw/share/desktop-directories'
menuentry = MenuEntry(directory, d)
menuentry.Type  # AttributeError
```

Will get in on it on gitlab.freedesktop.org
