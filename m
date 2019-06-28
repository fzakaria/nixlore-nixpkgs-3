From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging the Deepin Desktop Environment
Date: Fri, 28 Jun 2019 16:14:32 +0000
Message-ID: <59023.c506791310@nixpkgs.nixlore.dev>
In-Reply-To: <59023@nixpkgs.nixlore.dev>
References: <59023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59023#issuecomment-506791310
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Any idea on how to handle a package that originally install files at `/var`?

All files installed by [`dde-account-faces`](https://github.com/linuxdeepin/dde-account-faces) are placed at `/var/lib/AccountsService/icons/`.

Other packages look for them at that location:
```
$ grep --color -r '/var/lib/AccountsService'
dde-daemon/accounts/manager.go:	actConfigDir       = "/var/lib/AccountsService"
dde-daemon/accounts/user.go:	defaultUserIcon          = "file:///var/lib/AccountsService/icons/default.png"
dde-control-center/src/frame/modules/accounts/modifyavatarpage.cpp:        if (avatar.startsWith("file:///var/lib/AccountsService/icons/local"))
dde-session-ui/global_util/constants.h:static const QString CONFIG_FILE("/var/lib/AccountsService/users/");
```
