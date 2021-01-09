From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Sat, 09 Jan 2021 18:38:11 +0000
Message-ID: <30459.c757349102@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-757349102
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our whole `networking.wireguard` setup is somewhat scripted, so it being handled in oneshot services seems appropriate - there's just no long-running daemon here, but just a bunch of iproute2/wg command invocations.

The oneshot services setting up the interface do wait for `network-online.target` (which means DNS should be reachable), and since 1de35c7f5ecbfe3c5bae252f660068669eb62b7a, all the per-peer scripts depend on that script. They also set `WG_ENDPOINT_RESOLUTION_RETRIES = "infinity"`, which should help with some intermittent DNS blips.

@sjau the original issue seems to be solved. If you still experience problems, please open a new issue with a reproducer and up2date logs.
