From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Fri, 23 Nov 2018 16:50:23 +0000
Message-ID: <48423.c441285092@nixpkgs.nixlore.dev>
In-Reply-To: <48423@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#issuecomment-441285092
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reworked the module a bit again, this time to no longer use a config file at all, but instead to pass all configuration through systemd service command line options. (Support is still there in the wrapper, since backwards compatibility with existing config files is required by bees upstream before the wrapper will be considered for merge).

A bug in command-line parsing in the wrapper (I was mixing my idioms) was also shaken out in the process.
