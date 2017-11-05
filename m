From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tahoe-LAFS service module is broken
Date: Sun, 05 Nov 2017 10:10:00 +0000
Message-ID: <25273.c341961932@nixpkgs.nixlore.dev>
In-Reply-To: <25273@nixpkgs.nixlore.dev>
References: <25273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25273#issuecomment-341961932
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess no.

Meanwhile, I manages to start the introducer with the following redefinition in my `configuration.nix`:
```
  services.tahoe.introducers.test.nickname = "test";
  # patching, see https://github.com/NixOS/nixpkgs/issues/25273
  systemd.services."tahoe.introducer-test".preStart = ''
    if [ ! -d '/var/db/tahoe-lafs/introducer-test' ]; then
      mkdir -p /var/db/tahoe-lafs
      tahoe create-introducer --hostname=${config.networking.hostName} '/var/db/tahoe-lafs/introducer-test'
    fi
    cp /etc/tahoe-lafs/introducer-test.cfg '/var/db/tahoe-lafs/introducer-test'/tahoe.cfg
  '';
```
