From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME characters not launcable via GNOME shell
Date: Sun, 04 Feb 2018 01:45:03 +0000
Message-ID: <31168.c362873030@nixpkgs.nixlore.dev>
In-Reply-To: <31168@nixpkgs.nixlore.dev>
References: <31168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31168#issuecomment-362873030
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gnome-shell uses a dbus service, which executes $out/share/org.gnome.Characters/org.gnome.Characters
> that output is not wrapped, causing a crash when run

That is correct. The crash is caused by schemas not being found.

> wrapping that output (with wrapGAppsHook) results in the gsettings schema issue

Wrapping the file fixes the schema lookup but instead breaks gresource lookup (which is based on entry point name).

> Moving on, I think I have a patch. I fix the program_name in gnome3.gjs with the following patch:

That would work for fixing the second issue but it is not really upstreamable.

> I then also ensure that wrapGAppsHook is run for the gnome3.gnome-characters package:

Yes, this will be needed, though you should prevent double-wrapping, see my [original patch](https://github.com/jtojnar/nixpkgs/commit/673c4fc907e2aad454f8752e100bc57e43ebe18e).

> For me, Polari exhibits the same bug. Is that what you are referring to?

Are you sure? Polari places the executable to `bin` so it is patched correctly; it works fine for me. I thought Polari previously used `share` directory like `gnome-characters` does but apparently not, had to be some other app.
