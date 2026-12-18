From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Fri, 18 Dec 2026 00:39:20 +0000
Message-ID: <552103.c7825970179@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7825970179
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218003920.slcXfoJt5Cx2EeVVhYsEUPfP8cT2hDTv1bSCtyTXJsE@z>

Another thing that could be improved:
When adding/removing a listener, this change will [only become active after restarting `stalwart.service`.](https://stalw.art/docs/server/listener/#applying-changes).

What about generating a hash consisting of all `bind`/`protocol`/`implicitTls` values of listeners in a provision setup and using a change of this hash as input to decide, whether to restart `stalwart.service` or not - e.g. by writing it as `Environment=LISTENER_HASH=ce93e9d8f3a2e9938e3930262554fb3125da2d94dc3f8647c8d02da1120bb20f` to the unit.

Are there better approaches to solve this problem?
