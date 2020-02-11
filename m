From: "y-usuzumi" <y-usuzumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for the desktop protocol is missing in KIO after upgrading to plasma desktop 5.17.5
Date: Tue, 11 Feb 2020 08:52:46 +0000
Message-ID: <79707.c584531115@nixpkgs.nixlore.dev>
In-Reply-To: <79707@nixpkgs.nixlore.dev>
References: <79707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79707#issuecomment-584531115
X-GitHub-Login: y-usuzumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beside 'desktop', some other protocols are not working either. By checking `journalctl` I found similar error messages in other programs:

```
...
2月 10 10:16:04 DCHORUS-LEGION-NIXOS org.freedesktop.FileManager1[1119]: kf5.kio.core: couldn't create slave: "klauncher 回应：Unknown protocol 'desktop'.\n"
...
2月 10 11:36:48 DCHORUS-LEGION-NIXOS org.kde.kdeconnect[1119]: kf5.kio.core: couldn't create slave: "klauncher 回应：Unknown protocol 'tags'.\n"
...
2月 10 12:03:04 DCHORUS-LEGION-NIXOS xsession[1112]: kf5.kio.core: couldn't create slave: "klauncher 回应：Unknown protocol 'tags'.\n"
...
2月 10 12:03:04 DCHORUS-LEGION-NIXOS xsession[1112]: kf5.kio.core: couldn't create slave: "klauncher 回应：Unknown protocol 'thumbnail'.\n"
...
```
