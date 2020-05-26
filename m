From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 26 May 2020 12:18:25 +0000
Message-ID: <88767.c633988889@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#issuecomment-633988889
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It seems phosh controls squeekboard visibility via dbus: https://source.puri.sm/Librem5/phosh/-/blob/master/src/osk-manager.c#L17. The .desktop file should be unrelated.
> > One should be able to show/hide the keyboard with the following commands:
> > $ busctl call --user sm.puri.OSK0 /sm/puri/OSK0 sm.puri.OSK0 SetVisible b true
> > $ busctl call --user sm.puri.OSK0 /sm/puri/OSK0 sm.puri.OSK0 SetVisible b fals
> 
> @flokli I'm not sure but I think the desktop file is used to register/activate the domain with an application https://developer.gnome.org/desktop-entry-spec/ so dbus neens to find the desktop file.
> but I don't know..

Hmm… inside the `.desktop` file, you can specify that this can be dbus-activated, and I can also see a squeekboard [interface file](https://developer.gnome.org/desktop-entry-spec/#dbus) in their [sources](https://source.puri.sm/Librem5/squeekboard/-/commit/c1af9b2ba423a8ff31dd903492cdae9ad46fdea4).

I'm not sure if that's already enough to get dbus-activated user applications, or if it needs something like a systemd user daemon.

You might be able to take a look at how it's done in PureOS, by looking at their [image](https://developer.puri.sm/Librem5/Development_Environment/Boards/qemu.html)).
