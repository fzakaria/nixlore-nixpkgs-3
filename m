From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 11 Apr 2020 07:43:13 +0000
Message-ID: <82920.c612357697@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-612357697
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmilata it seems like some settings are not yet available within the new config-format, thus i was required to write a `/etc/jitsi/videobridge/sip-communicator.properties`.

the settings in question (for NAT):
- `org.ice4j.ice.harvest.NAT_HARVESTER_LOCAL_ADDRESS` 
- `org.ice4j.ice.harvest.NAT_HARVESTER_PUBLIC_ADDRESS`

i am not sure if they are just not available yet or if i just didn't find their new-config-equivalent in the documentation.

maybe it is a good idea to still have the `sip-communicator.properties`-file as a restartTrigger?
