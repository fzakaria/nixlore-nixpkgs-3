From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document Postgresql upgrade
Date: Tue, 01 Mar 2016 12:06:23 +0000
Message-ID: <7454.c190689278@nixpkgs.nixlore.dev>
In-Reply-To: <7454@nixpkgs.nixlore.dev>
References: <7454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7454#issuecomment-190689278
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I strongly agree we should switch the default superuser to `postgres`.

Currently, it seems impossible to use `pg_upgrade` to upgrade postgresql databases due to NixOS using the `root` superuser: `pg_upgrade` simply refuses to run as root.
