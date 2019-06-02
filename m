From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: at-spi2-core has a large closure size
Date: Sun, 02 Jun 2019 01:09:38 +0000
Message-ID: <62421.c497989725@nixpkgs.nixlore.dev>
In-Reply-To: <62421@nixpkgs.nixlore.dev>
References: <62421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62421#issuecomment-497989725
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was hoping we could get rid of the dependency on systemd.out, which is pretty big. NixOS users will have systemd already installed but not necessarily for those installing outside of NixOS. ```systemd.lib``` is probably okay because it is so small.

```
$ nix why-depends -a /nix/store/dglh318sp4xzybap1mm2mlcy8rv1nkl6-at-spi2-core-2.32.1 /nix/store/6bvd29jny80ka8df9prr5hrl5yz7d98k-systemd-239.20190219
/nix/store/dglh318sp4xzybap1mm2mlcy8rv1nkl6-at-spi2-core-2.32.1
╚═══libexec/at-spi-bus-launcher: …a boolean but got %s./nix/store/daizqdqrm7g4favv814hnijmqhay8hs4-dbus-1.12.12/bin/dbus-daemon...…
    => /nix/store/daizqdqrm7g4favv814hnijmqhay8hs4-dbus-1.12.12
    ╚═══etc/systemd/user/dbus.socket: …t/bus.ExecStartPost=-/nix/store/6bvd29jny80ka8df9prr5hrl5yz7d98k-systemd-239.20190219/bin/system…
        => /nix/store/6bvd29jny80ka8df9prr5hrl5yz7d98k-systemd-239.20190219
```

Could we just add a bin output for dbus?
