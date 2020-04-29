From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Wed, 29 Apr 2020 23:14:49 +0000
Message-ID: <82920.c621517623@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-621517623
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed:
* moved jitsi-videobridge into its own module `services.jitsi-videobridge`
  * setting `services.jitsi-meet.videobridge.enable = true` enables this service and configures it to connect to XMPP server on localhost
  * this means the configuration options were renamed, e.g. `services.jitsi-meet.videobridge.openFirewall` -> `service.jitsi-videobridge.openFirewall`
* made the videobridge HOCON config generation slightly saner (IMO)
* added options for configuring NAT addresses - `service.jitsi-videobridge.nat.publicAddress` and `service.jitsi-videobridge.nat.localAddress`
* jicofo now skips certificate validation instead of fiddling with JKS, should be fine since we're connecting to localhost
* added check for required environment variables to `jitsi-meet-init-secrets`
* updated to latest stable versions

Feedback appreciated. Hoping to address the other outstanding issues in the near future.

----

@Zhen-hao Sorry, not in this PR.
