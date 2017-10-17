From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmr-stak-cpu: init at 1.3.0
Date: Tue, 17 Oct 2017 16:05:08 +0000
Message-ID: <30511.c337281429@nixpkgs.nixlore.dev>
In-Reply-To: <30511@nixpkgs.nixlore.dev>
References: <30511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30511#issuecomment-337281429
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its looks for its configuration in the same directory

```
$ find /nix/store/9wmy1qpw8qrp94s0mvh3rdbpxi1gz68k-xmr-stak-cpu-1.3.0/
/nix/store/9wmy1qpw8qrp94s0mvh3rdbpxi1gz68k-xmr-stak-cpu-1.3.0/
/nix/store/9wmy1qpw8qrp94s0mvh3rdbpxi1gz68k-xmr-stak-cpu-1.3.0/bin
/nix/store/9wmy1qpw8qrp94s0mvh3rdbpxi1gz68k-xmr-stak-cpu-1.3.0/bin/xmr-stak-cpu
/nix/store/9wmy1qpw8qrp94s0mvh3rdbpxi1gz68k-xmr-stak-cpu-1.3.0/bin/config.txt
$ xmr-stak-cpu
[2017-10-17 17:04:39] : Failed to open config file config.txt.
```

This needs to be fixed otherwise `config.txt` cannot be changed.
