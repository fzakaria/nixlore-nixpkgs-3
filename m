From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox sync module broken (fails to build)
Date: Wed, 24 May 2017 16:23:10 +0000
Message-ID: <25530.c303776519@nixpkgs.nixlore.dev>
In-Reply-To: <25530@nixpkgs.nixlore.dev>
References: <25530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25530#issuecomment-303776519
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann What node-based thing are you talking about? The [official repo for the syncserver 1.5](https://mozilla-services.readthedocs.io/en/latest/howtos/run-sync-1.5.html) is still getting commits every now and then.

Btw the Dockerfile included in the repo does work, for the ones who really want to run the syncserver right now. Quick how to:

- Install Docker (`virtualisation.docker.enable = true` in configuration.nix)
- `git clone https://github.com/mozilla-services/syncserver && cd syncserver`
- `docker build -t syncserver .`
- `docker run -p 127.0.0.1:5000:32768 syncserver`

Should work like this, using docker for that is a bit pathetic though heh
