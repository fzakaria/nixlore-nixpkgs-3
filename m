From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Tue, 14 Apr 2020 00:57:31 +0000
Message-ID: <82920.c613168425@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-613168425
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@georgyo thank you for the configuration sample! I think having an option to enable coturn could be a nice feature - preferably in another PR though, this one is getting quite large already:/

FWIW the Debian installer also installs it. The Docker image doesn't, perhaps due to more involved network setup?

---

(edit)
From https://community.jitsi.org/t/turn-server/15455/4:
> That is true, a turn server is just a relay and jvb is a relay. So if your p2p is not able to establish a direct connection it needs a relay. But if there is none (no turn) it will fallback and use jvb.
Jvb with all the simulcast logic and everything is optimized for multiparty calls, so leaving p2p away from jvb and using the turn server gives better experience to users and unloads the jvb.

> And there is one more difference, jvb can make pseudo ssl tcp connections which is some times detected from very restricted enterprise firewalls and dropped. Using coturn on port 443 with valid certificate, it establishes a normal like https connection and firewalls cannot drop it. So these are the differences.
