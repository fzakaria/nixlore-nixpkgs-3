From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 16:04:35 +0000
Message-ID: <82920.c616650266@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-616650266
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NinjaTrappeur 

> I understand that under the hood, it uses a
XMPP server as signaling server in charge of setting up a sip link
between two the computer and the media server.

This is not true. It uses XMPP as a signaling server to set up a WebRTC link. Jigasi is a component that can also hook in a SIP connection, but unless you want to be able to dial in/out, SIP is not used. It's purely WebRTC, which could still be tested in theory.
