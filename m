From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Sat, 18 Apr 2020 11:04:27 +0000
Message-ID: <84139.c615842271@nixpkgs.nixlore.dev>
In-Reply-To: <84139@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#issuecomment-615842271
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added ability to change user for service using `systemd.services.gitlab-runner.serviceConfig` options. Configuration script will still be executed as `root`.
Tested changing `User` to `root`, unprivileged user and rolling back to `DynamicUser`, no manual `chown`'s was needed.
Not sure if there should be dedicated options for this.
