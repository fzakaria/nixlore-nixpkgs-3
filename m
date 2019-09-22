From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.influxdb service requires java ?
Date: Sun, 22 Sep 2019 15:52:41 +0000
Message-ID: <59124.c533893476@nixpkgs.nixlore.dev>
In-Reply-To: <59124@nixpkgs.nixlore.dev>
References: <59124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59124#issuecomment-533893476
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment I am using the following snippet to remove the option (`updateRecursive` is used behind the wheel and `collectd` is a list, which is why it works):   `config.services.influxdb.extraConfig.collectd = [{enable=false;}];`

I find this config strange since enabling collectd using `extraConfig.collectd = [{enable=true}};` will remove typesdb option and associated config...
