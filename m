From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Backport Plasma 5.8
Date: Tue, 08 Nov 2016 16:33:26 +0000
Message-ID: <20197.c259186816@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197#issuecomment-259186816
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You have networking.networkmanager.enable = true; in configuration.nix?

Yes and `nmcli` works for the normal user so I'm not without network.

> plasma-nm is not installed in your user's profile?

Yes, it is not installed for a normal user.

`/nix/store/xhpanjz21ycxqkj9w7cr85rvmqdgihk2-plasma-nm-5.8.3/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/PopupDialog.qml` is present in the system and readable to everyone. For some weird reason main.qml cannot load a file that's in the same directory.

The NM widget does not work on the desktop and not on the panel. I've tried a lot of other widgets. They all work.
