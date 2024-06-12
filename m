From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audit.log rotation
Date: Wed, 12 Jun 2024 09:30:57 +0000
Message-ID: <44059.c2162547950@nixpkgs.nixlore.dev>
In-Reply-To: <44059@nixpkgs.nixlore.dev>
References: <44059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44059#issuecomment-2162547950
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a continuously running VPS on NixOS 23.11 with `security.auditd.enable = true` since November 2023, and I found that the `/var/log/audit/audit.log` took up over 10GB last week after I upgraded it to 24.05. That's why I brought up this issue.
If I'm not misunderstanding, according to [src/auditd-event.c@audit-3.1.2](https://github.com/linux-audit/audit-userspace/blob/v3.1.2/src/auditd-event.c), log rotation will occur only when `config->num_logs > 1`, and according to [src/auditd-config.c@audit-3.1.2](https://github.com/linux-audit/audit-userspace/blob/v3.1.2/src/auditd-config.c), the default value of `config->num_logs` is `0L`. Therefore, the default action of `auditd` without a config file is no log rotation, and it's barely usable.

> @ljxfstorm do you use this nixos module? _and_ are you interested in enhancing it?

I'm not a heavy Nix user; I use NixOS as an easy-to-migrate solution for VPS and am not capable of contributing to `nixpkgs` currently. Maybe I'll enhance it someday, but I'm hoping someone can fix it sooner.
