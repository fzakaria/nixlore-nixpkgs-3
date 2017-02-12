From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL cannot be reloaded in place for routine configuration changes
Date: Sun, 12 Feb 2017 11:25:56 +0000
Message-ID: <5915.c279211966@nixpkgs.nixlore.dev>
In-Reply-To: <5915@nixpkgs.nixlore.dev>
References: <5915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5915#issuecomment-279211966
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we can use the [`include`](https://www.postgresql.org/docs/9.6/static/config-setting.html#CONFIG-INCLUDES) functionality to have files that only contain configuration options that require a restart, and configuration files that require a reload. It might then be possible to orchestrate restarting with some `systemd` units - for example one that on launch restarts PostgreSQL and one that reloads PostgreSQL.
