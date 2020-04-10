From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Fri, 10 Apr 2020 22:41:24 +0000
Message-ID: <84139.c612250311@nixpkgs.nixlore.dev>
In-Reply-To: <84139@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#issuecomment-612250311
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Replace the current module with this one but keeping all the currently supported options.

`workDir` option will not work correctly with `DynamicUser`. Should `DynamicUser` be dropped?

> Allow `.configFile` to override the config. I think that would cover most usecases of the current module.

I'll look into this.

> I think it would be better to have only one gitlab-runner module in nixpkgs.

The idea was to drop current one since it's broken anyway, but suggested changes sounds reasonable.
