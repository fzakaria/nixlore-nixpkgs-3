From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Thu, 16 Apr 2020 18:34:14 +0000
Message-ID: <82920.c614825106@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-614825106
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JosephLucas It's a bit more complicated than that. While you're with just two people, the connection is straight P2P, so it works. As soon as you have more than two, all the audio and video streams are passed through a component called the Jitsi Videobridge (jvb).

As you can see in the PR, you'll need to open up `jvbConfig.videobridge.ice.tcp.port` and `jvbConfig.videobridge.ice.udp.port` (TCP and UDP respectively.) The defaults are 4443/tcp and 10000/udp.

The jvb will also need to know about its own public IP. If your EC2 instance has a public IPv4 address directly attached to it, the jvb will discover it from the metadata service on its own. If not, it will have to be set. See the defaults for `services.jitsi-meet.videobridge.extraProperties` to see how that's done.
