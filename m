From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix .desktop file name
Date: Tue, 14 Nov 2017 13:33:53 +0000
Message-ID: <23518.c344260045@nixpkgs.nixlore.dev>
In-Reply-To: <23518@nixpkgs.nixlore.dev>
References: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518#issuecomment-344260045
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 You can safely remove all the references to userapp-Nightly... in ~/.config/mimeapps.list. These are old entries inserted by firefox. 

The `file:///run/current-system/sw/share/applications/chromium.desktop` in `~/.config/plasma-org.kde.plasma.desktop-appletsrc` should be changed to `.../chromium-browser.desktop`. Even better, you could just remove it, logout (or restart) and add the shortcut again to your desktop.

If deleting the line does not remove the shortcut, we will have to look elsewhere for its definition.
