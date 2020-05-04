From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: re-enable networking tests
Date: Mon, 04 May 2020 13:36:22 +0000
Message-ID: <86486.c623468220@nixpkgs.nixlore.dev>
In-Reply-To: <86486@nixpkgs.nixlore.dev>
References: <86486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86486#issuecomment-623468220
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I tried squinting at the logs to spot the error, the only parts I found were nixos-test driver specific failures:

```
  File "/nix/store/qv7jilbizwv4cz2rbh46hhkyzavwp4bv-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 748 in process_serial_output
Current thread 0x0000fffff7ff5780 (most recent call first):
/nix/store/rsjp3g6hny6b7m3m6kv753lps0pvdqak-stdenv-linux/setup: line 1271:     6 Aborted                 (core dumped) LOGFILE=$out/log.xml tests='exec(os.environ["testScript"])' /nix/store/5gzzr77gg756pgxdk76wyhjshyfkvcl6-nixos-test-driver-vlan-Networking-Networkd/bin/nixos-test-driver
```

```
  File "/nix/store/qv7jilbizwv4cz2rbh46hhkyzavwp4bv-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 748 in process_serial_output
Current thread 0x0000fffff7ff5780 (most recent call first):
/nix/store/rsjp3g6hny6b7m3m6kv753lps0pvdqak-stdenv-linux/setup: line 1271:     6 Aborted                 (core dumped) LOGFILE=$out/log.xml tests='exec(os.environ["testScript"])' /nix/store/5gzzr77gg756pgxdk76wyhjshyfkvcl6-nixos-test-driver-vlan-Networking-Networkd/bin/nixos-test-driver
```

I couldn't spot some "networking-specific flakiness in there - it looks more like a generic test-driver flakyness, maybe only happening under high load?

@tfc, any ideas?
