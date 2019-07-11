From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker.nix: Add options for named volumes and networks
Date: Thu, 11 Jul 2019 14:44:14 +0000
Message-ID: <64580.c510516066@nixpkgs.nixlore.dev>
In-Reply-To: <64580@nixpkgs.nixlore.dev>
References: <64580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64580#issuecomment-510516066
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added some `|| true` at the end of the `docker {volume,network} rm` lines, so that failing to delete a volume or network (presumably because they are in use) does not prevent the docker unit from starting.

I ran into this with `gitlab-runner`. The helper image it uses to handle shared operations, and specifically the handling of shared cache, creates an anonymous volume which my changes to the docker module will try (and fail) to delete.
