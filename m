From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Sun, 22 Mar 2020 16:17:56 +0000
Message-ID: <81079.c602233719@nixpkgs.nixlore.dev>
In-Reply-To: <81079@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#issuecomment-602233719
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work now the preferences @jtojnar, but the enable extension button is disabled...
I think it's related to the journalctl error:
```
Mar 22 13:16:00 gregnix-note .gnome-shell-wr[2084]: JS ERROR: Extension text_translator@awamper.gmail.com: TypeError: this._player is null
                                                    GoogleTTS@/run/current-system/sw/share/gnome-shell/extensions/text_translator@awamper.gmail.com/google_tts.js:12:9
                                                    _init@/run/current-system/sw/share/gnome-shell/extensions/text_translator@awamper.gmail.com/translator_dialog.js:333:28
                                                    TranslatorExtension@/run/current-system/sw/share/gnome-shell/extensions/text_translator@awamper.gmail.com/extension.js:287:24
                                                    enable@/run/current-system/sw/share/gnome-shell/extensions/text_translator@awamper.gmail.com/extension.js:1079:18
                                                    _callExtensionEnable@resource:///org/gnome/shell/ui/extensionSystem.js:160:32
                                                    loadExtension@resource:///org/gnome/shell/ui/extensionSystem.js:311:26
                                                    _loadExtensions/<@resource:///org/gnome/shell/ui/extensionSystem.js:536:18
                                                    collectFromDatadirs@resource:///org/gnome/shell/misc/fileUtils.js:27:17
                                                    _loadExtensions@resource:///org/gnome/shell/ui/extensionSystem.js:515:19
                                                    _enableAllExtensions@resource:///org/gnome/shell/ui/extensionSystem.js:545:18
                                                    _sessionUpdated@resource:///org/gnome/shell/ui/extensionSystem.js:576:18
                                                    init@resource:///org/gnome/shell/ui/extensionSystem.js:54:14
                                                    _initializeUI@resource:///org/gnome/shell/ui/main.js:244:22
                                                    start@resource:///org/gnome/shell/ui/main.js:138:5
                                                    @<main>:1:47
```
