From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge: init at 1.7.1
Date: Sat, 18 Apr 2020 13:25:41 +0000
Message-ID: <82308.c615871098@nixpkgs.nixlore.dev>
In-Reply-To: <82308@nixpkgs.nixlore.dev>
References: <82308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82308#issuecomment-615871098
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puzzlewolf  @baconpaul Thanks!

Now all we need is a way to make zenity work without installing it globally or in the user profile.
I tried the folowing in the patchPhase:
```
    substituteInPlace src/linux/UserInteractionsLinux.cpp --replace zenity ${gnome3.zenity}/bin/zenity
    substituteInPlace src/common/gui/PopupEditorDialog.cpp --replace zenity ${gnome3.zenity}/bin/zenity
```
but that gave a build error.
Any ideas?
