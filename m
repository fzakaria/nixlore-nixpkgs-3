From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sat, 22 Sep 2018 20:56:26 +0000
Message-ID: <47059.c423772827@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-423772827
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have actually got the extension to run, not work though. In my gnome session. With only the python change above. It shows up in the panel and conflicts on ports with kdeconnect. So I disabled kdeconnect for now.

And I managed to list my device in kdeconnect on my phone.

When I try to pair kdeconnect with gsconnect I get the following message in the log:
```
Sep 22 22:55:18 ford .daemon.js-wrap[1439]: JS ERROR: Error: Requiring Atspi, version 2.0: Typelib file for namespace 'Atspi', version '2.0' not found
                                            @/nix/store/i15vmjnh9m0qqwgdlqnq606q2519qhyx-gnome-shell-gsconnect-20180922.1/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/plugins/mousepad.js:3:7
                                            _handleIdentity@/nix/store/i15vmjnh9m0qqwgdlqnq606q2519qhyx-gnome-shell-gsconnect-20180922.1/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/device.js:270:17
                                            _init@/nix/store/i15vmjnh9m0qqwgdlqnq606q2519qhyx-gnome-shell-gsconnect-20180922.1/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/device.js:110:13
                                            _ensureDevice@/nix/store/i15vmjnh9m0qqwgdlqnq606q2519qhyx-gnome-shell-gsconnect-20180922.1/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/.daemon.js-wrapped:244:22
                                            _onIncomingIdentity@/nix/store/i15vmjnh9m0qqwgdlqnq606q2519qhyx-gnome-shell-gsconnect-20180922.1/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/lan.js:239:36
                                            @/nix/store/i15vmjnh9m0qqwgdlqnq606q2519qhyx-gnome-shell-gsconnect-20180922.1/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/.daemon.js-wrapped:888:2
Sep 22 22:55:19 ford .daemon.js-wrap[1439]: JS ERROR: Error: Requiring Atspi, version 2.0: Typelib file for namespace 'Atspi', version '2.0' not found
                                            @/nix/store/i15vmjnh9m0qqwgdlqnq606q2519qhyx-gnome-shell-gsconnect-20180922.1/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/plugins/mousepad.js:3:7
                                            _handleIdentity@/nix/store/i15vmjnh9m0qqwgdlqnq606q2519qhyx-gnome-shell-gsconnect-20180922.1/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/device.js:270:17
                                            _init@/nix/store/i15vmjnh9m0qqwgdlqnq606q2519qhyx-gnome-shell-gsconnect-20180922.1/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/device.js:110:13
                                            _ensureDevice@/nix/store/i15vmjnh9m0qqwgdlqnq606q2519qhyx-gnome-shell-gsconnect-20180922.1/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/.daemon.js-wrapped:244:22
                                            _onIncomingIdentity@/nix/store/i15vmjnh9m0qqwgdlqnq606q2519qhyx-gnome-shell-gsconnect-20180922.1/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/lan.js:239:36
                                            @/nix/store/i15vmjnh9m0qqwgdlqnq606q2519qhyx-gnome-shell-gsconnect-20180922.1/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/.daemon.js-wrapped:888:2
Sep 22 22:55:22 ford .gnome-shell-wr[1058]: Object Shell.GenericContainer (0x518ce20), has been already finalized. Impossible to get any property from it.
```

So somethings missing for the JS.
