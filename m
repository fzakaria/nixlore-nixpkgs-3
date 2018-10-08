From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spotify: icon is broken
Date: Mon, 08 Oct 2018 16:50:20 +0000
Message-ID: <48062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48062
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installed `.desktop` file contains absolute path to an icon, which is not available:

```
Icon=/usr/share/spotify/icons/spotify-linux-128.png
```

I suggest to change this line to:

```
Icon=spotify-client
```

The desktop environment should correctly guess the file extension.

Another, possibly unrelated issue is that I don't see the spotify directory in `$XDG_DATA_DIRS` variable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48062
