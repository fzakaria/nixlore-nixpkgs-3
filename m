From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Thu, 02 Apr 2020 15:37:09 +0000
Message-ID: <82920.c607921373@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-607921373
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus @davidak changing ports might be theoretically possible using `services.prosody.extraConfig` and `services.jitsi-meet.jicofo.config`, [this diagram might help](https://github.com/jitsi/jitsi-meet/blob/master/doc/manual-install.md#network-description). If you want to run this in a container you might also need to configure videobridge to [run behind NAT](https://github.com/jitsi/jitsi-meet/blob/master/doc/manual-install.md#running-behind-nat). I'm not sure many users will want to run this on a system with another xmpp server, if anything I'd expect they'd want to integrate jitsi-meet into a prosody instance used also for instant messaging.

@betaboon There's small complication that `interface_config.js` is not a JSON but javascript-mostly-containing-JSON. In order to be able to override defaults we'd either have to work around this or keep copy of the default settings in the module which is probably not a good idea. I'll look into it, meanwhile you can replace the file nginx serves as `interface_config.js` [like this](https://github.com/NixOS/nixpkgs/pull/82920/files#diff-970133a2432b6248d69645e4d5d0cb15R280-R284).
