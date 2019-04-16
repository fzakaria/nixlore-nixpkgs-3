From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsodium: 1.0.16 -> 1.0.17
Date: Tue, 16 Apr 2019 05:04:32 +0000
Message-ID: <59233.c483512343@nixpkgs.nixlore.dev>
In-Reply-To: <59233@nixpkgs.nixlore.dev>
References: <59233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59233#issuecomment-483512343
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my macOS 10.12 machine, dovecot builds but doesn't run properly (both with this PR and without this PR):

```
$ # With PR (b050097edfc54cf7c2b5bd655b4edfdfb2e98757 merged with 7303aad9855482ae801834bf76814df507228cb0):
$ nix-review pr -p nix -p nixUnstable -p toxvpn -p minisign -p dovecot -p powerdns 59233
[nix-shell:~/.cache/nix-review/pr-59233]$ ./results/dovecot/bin/dovecot
Fatal: Error reading configuration: stat(/etc/dovecot/dovecot.conf) failed: No such file or directory
```

```
$ # Without PR (098cf3b348a282321b5f117cf22d71cf04ad12d9):
$ nix-build -A dovecot
/nix/store/krw65ljy98302gf60kh5drpzf7issm0n-dovecot-2.3.5.1
$ /nix/store/krw65ljy98302gf60kh5drpzf7issm0n-dovecot-2.3.5.1/bin/dovecot
Fatal: Error reading configuration: stat(/etc/dovecot/dovecot.conf) failed: No such file or directory
```
