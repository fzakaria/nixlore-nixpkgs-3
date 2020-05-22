From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/acme: Specify SyslogIdentifier= for systemd services
Date: Fri, 22 May 2020 09:35:24 +0000
Message-ID: <86797.c632597753@nixpkgs.nixlore.dev>
In-Reply-To: <86797@nixpkgs.nixlore.dev>
References: <86797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86797#issuecomment-632597753
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could modify [`nixos/modules/system/boot/systemd.nix`](https://github.com/serokell/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix) to set `systemd.services.<name>.serviceConfig.SyslogIdentifier` without the `-pre-start`, `-start`, `-post-start`, `-reload`, `-pre-stop` and `-post-stop` suffixes.

However, this is going to be a matter of personal preference.

@kirelagin @lheckemann : what do you think after your work on #85428?
