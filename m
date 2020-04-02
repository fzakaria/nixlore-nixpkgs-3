From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist-electron: 1.19 -> 1.20
Date: Thu, 02 Apr 2020 19:51:27 +0000
Message-ID: <84119.rc402571676@nixpkgs.nixlore.dev>
In-Reply-To: <84119.rc402569703@nixpkgs.nixlore.dev>
References: <84119@nixpkgs.nixlore.dev> <84119.rc402569703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84119#discussion_r402571676
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/todoist-electron/default.nix b/pkgs/applications/misc/todoist-electron/default.nix
> @@ -4,18 +4,18 @@
> [...]
> +    sha256 = "0w885xqy1304cp6b0jll5lvm6b1zd1ciqjl97d2hkdi8c9gv3bqx";
>    };
>  
>    desktopItem = makeDesktopItem {
>      name = "Todoist";
>      exec = "todoist";
>      desktopName = "Todoist";
> -    categories = "Utility;Productivity";

The desktop file validation didn't recognize "Productivity" as a valid value for some reason (even though it did last time?), so I just took it out.

```
these derivations will be built:
  /nix/store/6l1xplwrlmb9bdljny0c1ghqrbzni0ab-Todoist.desktop.drv
  /nix/store/zvpg6395hqr6r4f4gdbk1gi3xxadjd1a-todoist-electron-1.20.drv
building '/nix/store/6l1xplwrlmb9bdljny0c1ghqrbzni0ab-Todoist.desktop.drv'...
Running desktop-file validation
/nix/store/p86gdc6hb8hhjysx1wyh1aysw4ilhcrw-Todoist.desktop/share/applications/Todoist.desktop: error: value "Utility;Productivity" for key "Categories" in group "Desktop Entry" contains an unregistered value "Productivity"; values extending the format should start with "X-"
builder for '/nix/store/6l1xplwrlmb9bdljny0c1ghqrbzni0ab-Todoist.desktop.drv' failed with exit code 1
cannot build derivation '/nix/store/zvpg6395hqr6r4f4gdbk1gi3xxadjd1a-todoist-electron-1.20.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zvpg6395hqr6r4f4gdbk1gi3xxadjd1a-todoist-electron-1.20.drv' failed
```

Should I have "X-Productivity" instead?
