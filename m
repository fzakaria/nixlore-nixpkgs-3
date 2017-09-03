From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome3.gpaste: Add GPaste service
Date: Sun, 03 Sep 2017 10:10:37 +0000
Message-ID: <28893.c326795857@nixpkgs.nixlore.dev>
In-Reply-To: <28893@nixpkgs.nixlore.dev>
References: <28893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28893#issuecomment-326795857
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose the gnome icon theme or something else is still missing in `buildInputs`

```console
$ systemctl status --user org.gnome.GPaste.Ui
● org.gnome.GPaste.Ui.service - GPaste user interface
   Loaded: loaded (/nix/store/z2xq8jmpjd13h6d8lkzhdrjc2vcrzgcj-gpaste-3.24.2/etc/systemd/user/org.gnome.GPaste.Ui.service; static; vendor preset: enabled)
   Active: active (running) since Sun 2017-09-03 11:06:58 BST; 41s ago
 Main PID: 19451 (.gpaste-ui-wrap)
   CGroup: /user.slice/user-1000.slice/user@1000.service/org.gnome.GPaste.Ui.service
           └─19451 /nix/store/z2xq8jmpjd13h6d8lkzhdrjc2vcrzgcj-gpaste-3.24.2/libexec/gpaste/gpaste-ui --gapplication-service
Sep 03 11:06:58 turingmachine systemd[9834]: Starting GPaste user interface...
Sep 03 11:06:58 turingmachine systemd[9834]: Started GPaste user interface.
Sep 03 11:06:58 turingmachine .gpaste-ui-wrap[19451]: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not pr
Sep 03 11:06:58 turingmachine .gpaste-ui-wrap[19451]: Could not find the icon 'edit-paste'. The 'hicolor' theme
                                                      was not found either, perhaps you need to install it.
                                                      You can get a copy from:
                                                              http://icon-theme.freedesktop.org/releases
```

![screen](https://user-images.githubusercontent.com/96200/30002077-6ea853ba-9098-11e7-8f1d-849befee3010.png)
