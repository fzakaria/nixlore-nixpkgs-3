From: "gstrauss" <gstrauss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: make daemons run as non-root
Date: Tue, 15 Jun 2021 01:55:22 +0000
Message-ID: <41092.c861110446@nixpkgs.nixlore.dev>
In-Reply-To: <41092@nixpkgs.nixlore.dev>
References: <41092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41092#issuecomment-861110446
X-GitHub-Login: gstrauss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: lighttpd supports systemd socket activation if lighttpd.conf contains `server.systemd-socket-activation = "enable"`  For typical usage of lighttpd, listening on a privileged port is the only root-level privilege that lighttpd needs at startup.  Another option is to have the firewall redirect the privileged port to a high port on which lighttpd can listen without needed to start with root.
