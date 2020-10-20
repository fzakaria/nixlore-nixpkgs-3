From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmacs: 1.99.11 -> 1.99.13
Date: Tue, 20 Oct 2020 17:06:45 +0000
Message-ID: <84816.c713008347@nixpkgs.nixlore.dev>
In-Reply-To: <84816@nixpkgs.nixlore.dev>
References: <84816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84816#issuecomment-713008347
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (i.e. without impure access to my systems qtwayland). Thank you for all your input.

You should never need that. Current `wrapQtAppsHook` implementation wraps executables with env vars for wayland users as well. However, you may want:

```sh
export QT_QPA_PLATFORM=wayland
```

Credit: https://wiki.archlinux.org/index.php/Wayland#GUI_libraries
