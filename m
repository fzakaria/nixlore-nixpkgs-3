From: "kacperwyczawski" <kacperwyczawski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to systemd-networkd
Date: Sun, 21 Apr 2024 16:23:14 +0000
Message-ID: <10001.c2068124648@nixpkgs.nixlore.dev>
In-Reply-To: <10001@nixpkgs.nixlore.dev>
References: <10001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10001#issuecomment-2068124648
X-GitHub-Login: kacperwyczawski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>```
># Wait for any interface to become available, not for all
> systemd.services."systemd-networkd-wait-online".serviceConfig.ExecStart = [
>    "" "${config.systemd.package}/lib/systemd/systemd-networkd-wait-online --any"
>];
>```

This can be achieved by [`systemd.network.wait-online.anyInterface = true;`](https://search.nixos.org/options?channel=unstable&show=systemd.network.wait-online.anyInterface&from=0&size=50&sort=relevance&type=packages&query=systemd.network.wait-online.anyInterface) option too.
