From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postresql: fix preStart script
Date: Sat, 29 Mar 2014 13:56:42 +0000
Message-ID: <2058.c38996177@nixpkgs.nixlore.dev>
In-Reply-To: <2058@nixpkgs.nixlore.dev>
References: <2058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2058#issuecomment-38996177
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but that's because pg_hba is set to use ident, so it works as root. But we don't want to have the superuser account called `root`, because that's not standard. Instead, we should use `postgres`, but create the data directory as root and change ownership to `postgres`.
