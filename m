From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs not starting
Date: Fri, 19 Oct 2018 15:36:41 +0000
Message-ID: <31084.c431405092@nixpkgs.nixlore.dev>
In-Reply-To: <31084@nixpkgs.nixlore.dev>
References: <31084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31084#issuecomment-431405092
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, `No such file or directory`. The binary from the website wont work as this is NixOS. I used the migration tools with `nix-shell` and it worked:

```
$ nix-shell -p ipfs-migrator
[nix-shell:~]$ sudo -u ipfs ipfs-6-to-7 -path /var/lib/ipfs/.ipfs
[nix-shell:~]$ sudo systemctl start ipfs # works
```

Thanks for the help.
