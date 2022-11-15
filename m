From: "nblock" <nblock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanagerapplet doesn't find icons as user package
Date: Tue, 15 Nov 2022 22:03:01 +0000
Message-ID: <32730.c1315917678@nixpkgs.nixlore.dev>
In-Reply-To: <32730@nixpkgs.nixlore.dev>
References: <32730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32730#issuecomment-1315917678
X-GitHub-Login: nblock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still facing this issue when running via `nm-applet --indicator` with waybar under wayland.

@xanderio In case you are missing parts of the icons/checkboxes - try to remove: 

```css
border: none;
border-radius: 0;
min-height: 0;
```
from https://github.com/xanderio/dotfiles/blob/main/home/desktop/wayland/waybar/style.css
