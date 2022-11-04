From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SANE: BJNP discovery is blocked by default firewall rules
Date: Fri, 04 Nov 2022 12:53:27 +0000
Message-ID: <28406.c1303483833@nixpkgs.nixlore.dev>
In-Reply-To: <28406@nixpkgs.nixlore.dev>
References: <28406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28406#issuecomment-1303483833
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just spent a day debugging this, without knowing about this issue :facepalm:

(Btw, scanner discovery can also break thanks to some weird/bad interaction between avahi and IPv6 -- I ended up disabling IPv6 on my scanner to make detection work.)

Maybe we should add a `hardware.sane.openFirewall` option, to make this a bit more discoverable?
