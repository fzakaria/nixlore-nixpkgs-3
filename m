From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/synapse-bt: init
Date: Tue, 02 Jul 2019 06:58:02 +0000
Message-ID: <63916.c507546541@nixpkgs.nixlore.dev>
In-Reply-To: <63916@nixpkgs.nixlore.dev>
References: <63916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63916#issuecomment-507546541
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of setting a default value for config you could do this inside the module implementation instead

The reason I can't do this is that it causes this to be output to the configuration file:
```toml
[disk.directory]
_type = "override"
content = "/var/lib/synapse-bt/downloads"
priority = 1000

[disk.session]
_type = "override"
content = "/var/lib/synapse-bt/session"
priority = 1000
```
