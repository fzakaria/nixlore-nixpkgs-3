From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: remove static uid/gid assignment
Date: Thu, 04 Jan 2018 08:45:19 +0000
Message-ID: <33370.c355227809@nixpkgs.nixlore.dev>
In-Reply-To: <33370@nixpkgs.nixlore.dev>
References: <33370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33370#issuecomment-355227809
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For services with a large amounts of files, we prefer static uids. Services usually fall into this category are databases, mail daemons or daemons maintaining media libraries. Also redis is a database, it does only maintain a single file for the database. When we upgrade to the next systemd version, we can switch to `DynamicUser` for services without static uid.
