From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: restart systemd service on abort
Date: Thu, 09 Jan 2020 16:04:36 +0000
Message-ID: <77158.c572628440@nixpkgs.nixlore.dev>
In-Reply-To: <77158@nixpkgs.nixlore.dev>
References: <77158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77158#issuecomment-572628440
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. `Restart=on-abnormal` is already set by upstream `mariadb`:
https://github.com/MariaDB/server/blob/10.5/support-files/mariadb.service.in

I assume (non-mariadb) mysql behaves similar enough when it's crashing.
