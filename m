From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When enable private network, NixOS container fail to start if hostname too long
Date: Tue, 16 Oct 2018 21:35:14 +0000
Message-ID: <15682.c430409458@nixpkgs.nixlore.dev>
In-Reply-To: <15682@nixpkgs.nixlore.dev>
References: <15682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15682#issuecomment-430409458
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fkjogu The assertion is one level deeper than the container module, so the interface name deriving can't have anything to do with it.

From a quick glance: Seems like the container module does not use `config.networking.interfaces` anymore(?) for its network configuration, but a set of hand-rolled scripts instead. Therefore, my general assertion in the `config.networking` module did not trigger, and the `container` module will need its own copy of the assertion, applied to the `name` attribute.
