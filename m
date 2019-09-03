From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.arc-menu: init at 31
Date: Tue, 03 Sep 2019 02:53:11 +0000
Message-ID: <67964.c527284296@nixpkgs.nixlore.dev>
In-Reply-To: <67964@nixpkgs.nixlore.dev>
References: <67964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67964#issuecomment-527284296
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it is good to let someone else test it to reduce the chance that it is only working on your computer due to some thing installed globally. Unfortunately, the fact that environment variables are inherited by child processes makes the isolation hard.

I also like to click through the extension with `journaltl -xeaf` running in the terminal and checking for any errors. Here I only saw
```
JS WARNING: [/run/current-system/sw/share/gnome-shell/extensions/arc-menu@linxgem33.com/controller.js 46]: reference to undefined property "currentMonitorIndex"
```
when it was enabled and
```
JS ERROR: Error: No signal connection 0 found
                                            _disconnect@resource:///org/gnome/gjs/modules/signals.js:78:11
                                            _onDestroy@/run/current-system/sw/share/gnome-shell/extensions/arc-menu@linxgem33.com/menu.js:284:13
                                            callParent@/run/current-system/sw/share/gnome-shell/extensions/arc-menu@linxgem33.com/utils.js line 74 > eval:1:180
                                            _onDestroy@/run/current-system/sw/share/gnome-shell/extensions/arc-menu@linxgem33.com/menu.js:325:13
                                            _disableButton@/run/current-system/sw/share/gnome-shell/extensions/arc-menu@linxgem33.com/controller.js:355:9
                                            destroy@/run/current-system/sw/share/gnome-shell/extensions/arc-menu@linxgem33.com/controller.js:368:13
                                            _disableButton@/run/current-system/sw/share/gnome-shell/extensions/arc-menu@linxgem33.com/extension.js:165:5
                                            disable/<@/run/current-system/sw/share/gnome-shell/extensions/arc-menu@linxgem33.com/extension.js:90:39
                                            disable@/run/current-system/sw/share/gnome-shell/extensions/arc-menu@linxgem33.com/extension.js:90:5
                                            disableExtension@resource:///org/gnome/shell/ui/extensionSystem.js:79:9
                                            onEnabledExtensionsChanged/<@resource:///org/gnome/shell/ui/extensionSystem.js:293:9
                                            onEnabledExtensionsChanged@resource:///org/gnome/shell/ui/extensionSystem.js:290:5

```
when it was disabled. Both should probably be reported upstream.
