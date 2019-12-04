From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GIMP: does not reuse already running GIMP instance
Date: Wed, 04 Dec 2019 18:57:03 +0000
Message-ID: <36341.c561789285@nixpkgs.nixlore.dev>
In-Reply-To: <36341@nixpkgs.nixlore.dev>
References: <36341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36341#issuecomment-561789285
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapper should have nothing to do with this – new process would be started even without it.

The way this is usually implemented is that the new process will notice another instance is already running and pass its arguments to it via IPC. GApplication is common implementation of this, replacing the deprecated libunique, but GIMP predates it so it is probably not using that.

**Edit:** GIMP indeed uses [its own implementation](https://gitlab.gnome.org/GNOME/gimp/blob/GIMP_2_10_14/app/gui/gui-unique.c#L376-434) but it looks okay. There must be some issue with your configuration. What user environment do you use?
