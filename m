From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A GNOME Shell extension breaks GNOME Shell
Date: Thu, 05 Oct 2017 18:51:52 +0000
Message-ID: <30022.c334558298@nixpkgs.nixlore.dev>
In-Reply-To: <30022@nixpkgs.nixlore.dev>
References: <30022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30022#issuecomment-334558298
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks suspicious:

    Oct 05 20:26:55 Alexey-BU403UA-NixOS .gnome-shell-wr[1160]: Error: Requiring GTop, version none: Typelib file for namespace 'GTop' (any version) not found

Try adding `pkgs.gnome3.libgtop` to `services.xserver.desktopManager.gnome3.sessionPath`
