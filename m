From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Fri, 11 Oct 2019 11:54:52 +0000
Message-ID: <69559.c541033281@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-541033281
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news everyone!

While investigating this issue in a non-Nix way, I've encountered many instructions such as [this](https://www.reddit.com/r/openbsd/comments/coglbq/cups_printer_not_showing_up_in_gtk_apps/) and [this](https://forum.manjaro.org/t/gtk3-pdf-readers-dont-show-the-printer/48519/20) stating that this issue is related to gtk3's use of the cups libraries.

This led me to the conclusion that the problem is with gtk's cups printing backend. These backends can be found here:

```
/nix/store/...-gtk+3-3.24.8/lib/gtk-3.0/3.0.0/printbackends/
```

Their inclusion is controlled in Nix here:

https://github.com/NixOS/nixpkgs/blob/1739d34904601ce9be8a0dea50ffd3644b81f54b/pkgs/development/libraries/gtk/3.x.nix#L36-L42

Current GTK3 in master is not yet compiled by hydra so it may take a while until you'll see the update maybe improving something. Besides that, our version of cups is outdated for 2 weeks now ([v2.3.0](https://github.com/apple/cups/releases/tag/v2.3.0)).

While attempting to update cups through an overlay in my `configuration.nix`, Somehow, and I don't know why, without even restarting Firefox, I suddenly was able to see my printers in the dialog! :tada:

![All printers showen](https://user-images.githubusercontent.com/10998835/66649426-ae0ff980-ec1d-11e9-9d48-26fca057410c.png)

`I'm pretty sure that once cups 2.3.0 will be here and the gtk will be recompiled with it, the issue will be fixed :relieved:.~ EDIT: It seems that although upgrading these might help, a simple workaround in the meantime is explained in [my next comment](https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-541045007).
