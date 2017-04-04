From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Replace Network-interfaces.target
Date: Tue, 04 Apr 2017 12:32:42 +0000
Message-ID: <18491.c291485296@nixpkgs.nixlore.dev>
In-Reply-To: <18491@nixpkgs.nixlore.dev>
References: <18491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18491#issuecomment-291485296
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda 

This PR changed several units to be pulled in by `network-setup.service` rather than a target (`network-interfaces.target`). This is wrong. On a switch to a new configuration. `network-setup.service` is not necessarily restarted, so any new dependencies will not be started. Target units OTOH are treated specially by switch-to-configuration and are started even when they are already running to ensure new dependencies are activated

For example, if I add the following to my configuration:
```
  networking.interfaces.enp0s31f6.ip4 =
    [ { address = "192.168.1.9";
        prefixLength = 24;
      }
    ];
```
than this will have no effect until I reboot my system or explicitly start `network-addresses-enp0s31f6.service`.

Probably these units should be made wanted by one of the networking targets.
