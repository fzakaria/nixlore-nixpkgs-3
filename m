From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Fri, 11 Oct 2019 13:01:14 +0000
Message-ID: <69559.c541054970@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-541054970
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

After reading [`gtkprintbackend.c`](https://gitlab.gnome.org/GNOME/gtk/blob/master/gtk/gtkprintbackend.c) I've discovered that this workaround works as well:

```
export GTK_PATH=${gtk3}/lib/gtk-3.0
```

We need to add this variable to all of the shell wrappers that wrap GTK3 based programs. Somewhere around here:

https://github.com/NixOS/nixpkgs/blob/1739d34904601ce9be8a0dea50ffd3644b81f54b/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L18-L23

What do you think @worldofpeace ?
