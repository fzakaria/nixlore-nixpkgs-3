From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 on Wayland sets `SSH_AUTH_SOCK` which breaks stuff
Date: Mon, 07 Sep 2020 02:08:49 +0000
Message-ID: <42291.c687979733@nixpkgs.nixlore.dev>
In-Reply-To: <42291@nixpkgs.nixlore.dev>
References: <42291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42291#issuecomment-687979733
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/21860 has ben merged since so `security.pam.services.login.enableGnomeKeyring = lib.mkForce false;` or even `services.gnome3.gnome-keyring.enable  = lib.mkForce false;` should work for you.
