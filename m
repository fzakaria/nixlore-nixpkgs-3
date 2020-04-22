From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Not creating stateDir on nginx systemd service unit restart
Date: Wed, 22 Apr 2020 11:43:03 +0000
Message-ID: <85752.c617726318@nixpkgs.nixlore.dev>
In-Reply-To: <85752@nixpkgs.nixlore.dev>
References: <85752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85752#issuecomment-617726318
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option `PermissionsStartOnly="true";` deprecated. The nginx service uses `sytemd.tmpfiles.rules`. The folder `/var/spool/nginx/` will be automatically created after rebooting the system.
