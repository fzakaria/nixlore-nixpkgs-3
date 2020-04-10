From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] nixos/network-interfaces: Assert that bridges can get an address via DHCP
Date: Fri, 10 Apr 2020 06:47:23 +0000
Message-ID: <84221.c611904470@nixpkgs.nixlore.dev>
In-Reply-To: <84221@nixpkgs.nixlore.dev>
References: <84221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84221#issuecomment-611904470
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should the assertion maybe be `cfg.useDHCP -> cfg.bridges == []`? Since a bridge may be created in `networking.bridges` without being configured in `networking.interfaces`.
