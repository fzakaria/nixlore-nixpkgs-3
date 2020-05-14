From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs/zed: email notifications are missing the hostname
Date: Thu, 14 May 2020 14:11:20 +0000
Message-ID: <87823.c628662833@nixpkgs.nixlore.dev>
In-Reply-To: <87823@nixpkgs.nixlore.dev>
References: <87823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87823#issuecomment-628662833
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed in my logs:
```
# journalctl -u zfs-zed.service -b
[…]
May 14 13:50:45 myhostname 6hlzsqli5dqindln5m2741rhzm9lfg2d-unit-script-zfs-zed-pre-start[10345]: /nix/store/6hlzsqli5dqindln5m2741rhzm9lfg2d-unit-script-zfs-zed-pre-start: line 2: hostname: command not found
May 14 13:50:45 myhostname 6hlzsqli5dqindln5m2741rhzm9lfg2d-unit-script-zfs-zed-pre-start[10345]: DEBUG hostname=''
May 14 13:50:45 myhostname 6hlzsqli5dqindln5m2741rhzm9lfg2d-unit-script-zfs-zed-pre-start[10345]: DEBUG pwd='/'
May 14 13:50:45 myhostname 6hlzsqli5dqindln5m2741rhzm9lfg2d-unit-script-zfs-zed-pre-start[10345]: DEBUG whoami='root'
[…]
```

So the environment is probably missing something for the `hostname` command to be available.
