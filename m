From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission-gtk fail
Date: Wed, 16 Apr 2014 21:28:49 +0000
Message-ID: <2295.c40654663@nixpkgs.nixlore.dev>
In-Reply-To: <2295@nixpkgs.nixlore.dev>
References: <2295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2295#issuecomment-40654663
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recently tested transmission-gtk, but didn't go through that code path
As far as I can see, transmission-gtk does not use itself gsettings, rather gtk itself (in particular org.gtk.Settings.FileChooser and org.gtk.Settings.ColorChooser). Perhaps either gtk3 skips the glib setup-hook, or all gtk applications need to be wrapped. @vcunat 
Also consider that without merging {system-path}/share/glib-2.0 (some desktop manager that does not merge /share/glib-2.0) and without wrapping with ${gtk3}/share, the app is still broken. Of course the best is to wrap all gtk apps.
