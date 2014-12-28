From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-journal-gatewayd: add systemd-journal group
Date: Sun, 28 Dec 2014 17:53:05 +0000
Message-ID: <5486.c68214050@nixpkgs.nixlore.dev>
In-Reply-To: <5486@nixpkgs.nixlore.dev>
References: <5486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5486#issuecomment-68214050
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not -1, on a working solution, and we are not using `systemd.conf` at all, if you want to use it, do:

```
  environment = {
    etc."tmpfiles.d/systemd.conf".text = builtins.readFile "${config.systemd.package}/example/tmpfiles.d/systemd.conf";
  }
```

and `/etc/tmpfiles.d/nixos.conf` is empty
