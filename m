From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB redirection not working in gnome-boxes, missing PolicyKit file from spice-gtk?
Date: Tue, 30 Jul 2024 05:38:56 +0000
Message-ID: <39129.c2257505642@nixpkgs.nixlore.dev>
In-Reply-To: <39129@nixpkgs.nixlore.dev>
References: <39129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39129#issuecomment-2257505642
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you need to install the package through `environment.systemPackages` for polkit rules to be picked up. Polkit rules allow you to grant privileged access so installing them through home manager would be insecure.

You should use `virtualisation.spiceUSBRedirection.enable = true` in your NixOS config, which will install `spice-gtk` polkit rules globally and create a suid helper.
