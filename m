From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcron fails to start
Date: Thu, 09 Jul 2026 15:38:27 +0000
Message-ID: <32882.c4926892652@nixpkgs.nixlore.dev>
In-Reply-To: <32882@nixpkgs.nixlore.dev>
References: <32882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32882#issuecomment-4926892652
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Looks resolved. /var/spool gets created 0755 by systemd's var.conf
  tmpfiles rule now (symlinked in through the tmpfiles module), so the
  parent-directory permission problem I hit is gone, and the fcron
  module creates /var/spool/fcron with the right owner in preStart
  anyway. Checked against current master with systemd 261. Closing.
