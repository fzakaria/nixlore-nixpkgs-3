From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.influxdb service requires java ?
Date: Sun, 19 May 2019 11:45:19 +0000
Message-ID: <59124.c493749900@nixpkgs.nixlore.dev>
In-Reply-To: <59124@nixpkgs.nixlore.dev>
References: <59124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59124#issuecomment-493749900
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm @offlinehacker can you think of way to not pull `collectd` (and java) when using `influxdb` ?

I was thinking of modifying this block to contionnaly define the `typesdb` attribute based on a config switch, but I am not sure this is the right way to do this...
```nix
collectd = [{
      enabled = false;
      typesdb = "${pkgs.collectd-data}/share/collectd/types.db";
      database = "collectd_db";
      bind-address = ":25826";
    }];
```
