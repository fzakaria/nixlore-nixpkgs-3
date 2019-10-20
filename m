From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: Get rid of most 'already initialized constant'-warnings
Date: Sun, 20 Oct 2019 15:09:57 +0000
Message-ID: <71428.c544261065@nixpkgs.nixlore.dev>
In-Reply-To: <71428@nixpkgs.nixlore.dev>
References: <71428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71428#issuecomment-544261065
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the package config directory is a symlink to `/run/gitlab/config`, which in turn is a symlink to `${cfg.statePath}/config` - the original `config` directory is renamed `config.dist` and is not reachable, so since it still works, we should be fine. :)
