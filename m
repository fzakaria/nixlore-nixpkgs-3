From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: Add QT_QPA_PLATFORM_PLUGIN_PATH
Date: Sun, 31 Dec 2017 17:53:57 +0000
Message-ID: <33146.c354616656@nixpkgs.nixlore.dev>
In-Reply-To: <33146@nixpkgs.nixlore.dev>
References: <33146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33146#issuecomment-354616656
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If revert will result in breakage, I'd rather have Krita broken in nix-shell rather than anywhere else.

The current situation is: Qt applications are broken in nix-shell, but work *if* the user installs them following the instructions. But integration plugins (themes, non-standard input methods, etc.) work! Of course, that hardly matters if the application doesn't run. And if the maintainer sets `QT_QPA_PLATFORM_PLUGIN_PATH`, integration probably breaks anyway.

The alternative is: Qt applications work everywhere, but integration plugins (themes, input methods) may be broken if the package maintainer and user don't follow instructions. This is essentially the state of affairs with GTK 3, and everybody seems happy enough with that.

In that light, the alternative seems strictly *less* broken than the current state of affairs, and anyway I cannot keep fielding the same bug reports over and over and over.
