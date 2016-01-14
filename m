From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: machinectl does not work
Date: Thu, 14 Jan 2016 06:41:27 +0000
Message-ID: <12347.c171553877@nixpkgs.nixlore.dev>
In-Reply-To: <12347@nixpkgs.nixlore.dev>
References: <12347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12347#issuecomment-171553877
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd-importd` will need to be enabled for this to work. FWIW, debain handles this by having a 'systemd-container' package containing `systemd-nspawn`, `systemd-machined`, `machinectl` and `systemd-importd` to avoid adding the extra dependencies to systems that don't care about containers.

It might be worth doing something similar with our systemd.
