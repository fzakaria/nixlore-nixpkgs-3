From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Mon, 04 Jan 2021 11:27:00 +0000
Message-ID: <74316.c753921300@nixpkgs.nixlore.dev>
In-Reply-To: <74316@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#issuecomment-753921300
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hmenke I think `systemd-nspawn@$machine.service` is necessary for integration with `machinectl start $machine`.
That is currently implemented as a call of `systemctl start systemd-nspawn@$machine.service` and no way to override the behavior.
