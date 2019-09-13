From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] machinectl compliant NixOS installation
Date: Fri, 13 Sep 2019 17:30:36 +0000
Message-ID: <67232.c531324653@nixpkgs.nixlore.dev>
In-Reply-To: <67232@nixpkgs.nixlore.dev>
References: <67232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67232#issuecomment-531324653
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be similar to  as: https://github.com/systemd/systemd/issues/7605

 status=238/STATE_DIRECTORY is thrown if systemd cannot create the `StateDirectory=` directory. 

This kind of stuff should only happen if there is something funky going on with `/var/lib`  (e.g. when `timesyncd` migrated away from `DynamicUser` but forgot to implement downgrade code, as linked above)
