From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Tue, 18 May 2021 13:35:50 +0000
Message-ID: <85073.c843177573@nixpkgs.nixlore.dev>
In-Reply-To: <85073@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#issuecomment-843177573
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, it doesn't look like anything depends on it, at least from the systemd perspective:

```
❯ sudo systemctl list-dependencies --reverse mount-pstore.service
mount-pstore.service
```
