From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: run nginx-config-reload as the nginx user and group
Date: Thu, 23 Apr 2020 08:29:22 +0000
Message-ID: <85820.c618259924@nixpkgs.nixlore.dev>
In-Reply-To: <85820@nixpkgs.nixlore.dev>
References: <85820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85820#issuecomment-618259924
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the unit. We now invoke `systemctl reload nginx.service` as root, and the check command (which creates the state files) as `cfg.user`. TBH, this is a scary unit in first place, and the `nginx` unit will be fixed to just handle proper reload on its own for master in a follow-up PR, but this is something also for backporting.
