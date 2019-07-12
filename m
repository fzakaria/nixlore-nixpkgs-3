From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zabbix:1.8 -> 4.0 | remove old packages
Date: Fri, 12 Jul 2019 10:01:06 +0000
Message-ID: <63581.c510829336@nixpkgs.nixlore.dev>
In-Reply-To: <63581@nixpkgs.nixlore.dev>
References: <63581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63581#issuecomment-510829336
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse your right about the possibility that dropping `postgresql` can break  for people using it but there was no one using it since the module itself was broke ( notice the extra `zabbix_server` in the execstart in the systemd unit : `serviceConfig.ExecStart = "@${pkgs.zabbix.server}/sbin/zabbix_server zabbix_server --config ${configFile}";`) . for the 2.2 and previous version there end of support is august 31 (check [this](https://www.zabbix.com/life_cycle_and_release_policy)) . I did remove them since many people tried to upgrade zabbix but they got annoyed and dropped it since they needed to manage many packages, Also as a rule of thumb i think in nixpkgs we tend to only keep the latest version on any packages. For your PR i think it is way better then this one since it introduces many more functionalities and options
