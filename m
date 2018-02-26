From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Mon, 26 Feb 2018 10:33:23 +0000
Message-ID: <34265.c368457740@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#issuecomment-368457740
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m for it, I [already disable wx for our rabbitmq docker image](https://gitlab.techcultivation.org/sangha/sangha-deployment/blob/bd04f830d0bb46e4152a8710fcae7aa26e163f61/containers/rabbitmq.nix#L26).

As you can see in that source file, the wx beam files are put in nonetheless, so `erlang_nox` should also throw them out if possible. Rabbitmq itself depends on `coreutils` because of one command used in a wrapper script, that can probably be patched out as well.
