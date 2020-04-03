From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Fri, 03 Apr 2020 01:19:40 +0000
Message-ID: <82920.c608177125@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-608177125
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed:
* update to current stable versions, upstream now uses jitsi-videobridge2 which is a major update - please test!
* videobridge and jicofo no longer use native libraries, only JARs so running on ARM is possible but probably not a good idea
* module now sets `net.core.rmem_max` and `net.core.netdev_max_backlog` sysctls (based on Debian package)
