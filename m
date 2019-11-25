From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
Date: Mon, 25 Nov 2019 18:22:10 +0000
Message-ID: <65235.c558278930@nixpkgs.nixlore.dev>
In-Reply-To: <65235@nixpkgs.nixlore.dev>
References: <65235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65235#issuecomment-558278930
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me under GNOME on nixos-unstable, exceptf for this hillarious gettext [substitution](https://github.com/elementary/code/blob/3.1.1/src/Application.vala#L262):
```
$ nix run -f . pantheon.elementary-code -c io.elementary.code --help
Usage:
  io.elementary.code [OPTION…] File

Help Options:
  -h, --help                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       Show help options
  --help-all                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       Show all help options
  --help-gtk                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       Show GTK+ Options

Application Options:
  -t, --new-tab                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    New Tab
  -n, --new-window                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 New Window
  -v, --version                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    Print version info and exit
  -s, --set=Project-Id-Version: scratch
Report-Msgid-Bugs-To: 
POT-Creation-Date: 2019-03-07 11:10-0800
PO-Revision-Date: 2019-01-28 08:10+0000
Last-Translator: Ciarán Ainsworth <ciaranainsworth@posteo.net>
Language-Team: English (United Kingdom) <https://weblate.elementary.io/projects/code/code/en_GB/>
Language: en_GB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Plural-Forms: nplurals=2; plural=n != 1;
X-Generator: Weblate 3.0.1
X-Launchpad-Export-Date: 2017-05-03 06:04+0000
     Set of plug-ins
  -c, --cwd=Project-Id-Version: scratch
Report-Msgid-Bugs-To: 
POT-Creation-Date: 2019-03-07 11:10-0800
PO-Revision-Date: 2019-01-28 08:10+0000
Last-Translator: Ciarán Ainsworth <ciaranainsworth@posteo.net>
Language-Team: English (United Kingdom) <https://weblate.elementary.io/projects/code/code/en_GB/>
Language: en_GB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Plural-Forms: nplurals=2; plural=n != 1;
X-Generator: Weblate 3.0.1
X-Launchpad-Export-Date: 2017-05-03 06:04+0000
     Current working directory
  --display=DISPLAY                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                X display to use
```
Probably something environmental. Do other applications exhibit this? Are there any more details in the journal? Does it happen again after you restart the session bus using `systemctl restart --user dbus` (will kill your session)?
