From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Gnome shell 3.36.2
Date: Thu, 30 Apr 2020 14:13:12 +0000
Message-ID: <86406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86406
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some nice things as fixups with the clipboard (eg. I can copy stuff from evince in wayland finally). Also some performance boosts.

Currently running this on my system.

News:

> 62377802efabc814dc4fa65fd9356525b825ab8c: gnome3.gnome-shell-extensions: 3.36.1 -> 3.36.2
> 	(https://ftp.gnome.org/pub/GNOME/sources/gnome-shell-extensions/3.36/gnome-shell-extensions-3.36.2.news)
> 	3.36.2
> 	* Misc. bug fixes and cleanups [Florian, Xiaoguang; [!113](https://gitlab.gnome.org/GNOME/gnome-shell-extensions/merge_requests/113), [!106](https://gitlab.gnome.org/GNOME/gnome-shell-extensions/merge_requests/106)]
>
> 	Contributors:
> 	  Florian MÃ¼llner, Xiaoguang Wang
>
> 	Translators:
> 	  Yosef Or Boczko [he], Kristjan SCHMIDT [eo]
>
> a59590a48483da681b8b6564776b0d648ecd189e: gnome3.mutter: 3.36.1 -> 3.36.2
> 	(https://ftp.gnome.org/pub/GNOME/sources/mutter/3.36/mutter-3.36.2.news)
> 	3.36.2
> 	* Sync timelines to hardware vsync [Daniel; [!724](https://gitlab.gnome.org/GNOME/mutter/merge_requests/724)]
> 	* Fix screencasting non-maximized windows [Jonas; [!1174](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1174)]
> 	* Make window-aliveness checks less aggressive [Jonas; [!1182](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1182)]
> 	* Fix stylus coordinates when using screen rotation [Jonas T.; [#1118](https://gitlab.gnome.org/GNOME/mutter/issues/1118)]
> 	* Preserve keyboard state on VT switch [Olivier; [!1185](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1185)]
> 	* Fix trackball button scrolling [Phillip; [#1120](https://gitlab.gnome.org/GNOME/mutter/issues/1120)]
> 	* Fix tiled monitor support [Jonas Å.; [!1199](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1199)]
> 	* Fix various clipboard issues [Carlos; [!1198](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1198), [!1203](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1203), [!1204](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1204), [!1186](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1186), [!1206](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1206)]
> 	* Synchronize shadows to server-side decorations [Olivier; [!1214](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1214)]
> 	* Fix overview key on X11 when using multiple keyboard layouts [Olivier; [!1219](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1219)]
> 	* Fix capturing with multiple stage views [Jonas Å.; [!1222](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1222)]
> 	* Fixed crashes [Jonas D., Carlos; [!1173](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1173), [!1183](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1183)]
> 	* Misc. bug fixes and cleanups [Andre, Georges, Simon, Christian, Carlos, Marco,
> 	  Pekka, Laurent, Jonas D.; [!1169](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1169), [!1170](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1170), [!1172](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1172), [!1168](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1168), [!1184](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1184), [!1200](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1200), [!1209](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1209),
> 	  [#1074](https://gitlab.gnome.org/GNOME/mutter/issues/1074), [!1208](https://gitlab.gnome.org/GNOME/mutter/merge_requests/1208)]
>
> 	Contributors:
> 	  Marco Trevisan (Treviño), Laurent Bigonville, Jonas Dreßler, Olivier Fourdan,
> 	  Carlos Garnacho, Andre Moreira Magalhaes, Simon McVittie,
> 	  Georges Basile Stavracas Neto, Pekka Paalanen, Christian Rauch, Jonas Troeger,
> 	  Daniel van Vugt, Phillip Wood, Jonas Ådahl
>
> 	Translators:
> 	  Dušan Kazik [sk], Christian Kirbach [de]
>
>
> 88f42237d8b771e0a4753890275c96d6e21ff2a2: gnome3.gnome-shell: 3.36.1 -> 3.36.2
> 	(https://ftp.gnome.org/pub/GNOME/sources/gnome-shell/3.36/gnome-shell-3.36.2.news)
> 	3.36.2
> 	* Add openPrefs() convenience method for extensions [Florian; [!1163](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1163)]
> 	* Bring back support for empty StIcons [Andre, Jonas D.; [!1173](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1173), [!1178](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1178)]
> 	* Wake up screen when unlocking programmatically [Florian; [!1158](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1158)]
> 	* Improve handling of scale-factor changes [Georges; [!1176](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1176)]
> 	* Fix translations of folder names [Florian; [#2623](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2623)]
> 	* Fix delay on lock screen after entering wrong password [Jonas D.; [#2655](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2655)]
> 	* Match ASCII alternatives of system actions [Will; [#2688](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2688)]
> 	* Tone down weekend days with events in calendar [Jakub; [#2588](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2588)]
> 	* Fix area screenshots on multi-monitor systems [Jonas Å; [!1224](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1224)]
> 	* Fix stuck lock screen after unlock [Jonas D., Florian; [#2446](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2446)]
> 	* Fixed crashes [Jonas D., Florian, Carlos; [#2584](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2584), [#2625](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2625), [!1223](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1223), [!1218](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1218)]
> 	* Misc. bug fixes and cleanups [Jonas Å., Marco, Andre, Florian, Jonas D.;
> 	  [!1155](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1155), [!1156](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1156), [!1169](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1169), [!1168](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1168), [#2551](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2551), [#2563](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2563), [!1172](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1172), [!1179](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1179), [!1160](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1160), [#2562](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2562), [#2578](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2578),
> 	  [!1203](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1203), [#2649](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2649), [#2628](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2628), [#2691](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2691), [#1615](https://gitlab.gnome.org/GNOME/gnome-shell/issues/1615), [#2607](https://gitlab.gnome.org/GNOME/gnome-shell/issues/2607), [!1228](https://gitlab.gnome.org/GNOME/gnome-shell/merge_requests/1228)]
>
> 	Contributors:
> 	  Marco Trevisan (Treviño), Jonas Dreßler, Carlos Garnacho,
> 	  Andre Moreira Magalhaes, Florian Müllner, Georges Basile Stavracas Neto,
> 	  Jakub Steiner, Will Thompson, Jonas Ådahl
>
> 	Translators:
> 	  Fabio Tomat [fur], Cheng-Chia Tseng [zh_TW], Danial Behzadi [fa],
> 	  Jiri Grönroos [fi], Ibai Oihanguren Sala [eu], Марко Костић [sr],
> 	  Rūdolfs Mazurs [lv], Rafael Fontenelle [pt_BR], Petr Kovář [cs],
> 	  Daniel Rusek [cs]
>
>
>
>

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86406
base-commit: c56c72b4f88f50da1d52592c9eace05a12e4e69b
