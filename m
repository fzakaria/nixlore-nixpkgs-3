From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Not creating stateDir on nginx systemd service unit restart
Date: Wed, 22 Apr 2020 22:47:57 +0000
Message-ID: <85752.c618079184@nixpkgs.nixlore.dev>
In-Reply-To: <85752@nixpkgs.nixlore.dev>
References: <85752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85752#issuecomment-618079184
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb sytemd-tmpfiles are only executed during configuration switching. I'd propose cleaning the cache-specific subfolders (`/var/spool/nginx/*cache`), instead of all of nginx's state.
