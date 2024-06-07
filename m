From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audit.log rotation
Date: Fri, 07 Jun 2024 08:45:50 +0000
Message-ID: <44059.c2154380446@nixpkgs.nixlore.dev>
In-Reply-To: <44059@nixpkgs.nixlore.dev>
References: <44059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44059#issuecomment-2154380446
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue remains in version 24.05.
The auditd service enabled by `security.auditd.enable` is shipped without a config file (`Config file /etc/audit/auditd.conf doesn't exist, skipping`). As a result, it outputs logs to the default path `/var/log/audit/audit.log` without any log rotation, which will take up a lot of disk space over time.
Additionally, there are no other options available for auditd except `enable` to change its behavior.
