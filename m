From: "louiz" <louiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biboumi: init at 6.1
Date: Sun, 08 Oct 2017 15:48:47 +0000
Message-ID: <30193.c335015633@nixpkgs.nixlore.dev>
In-Reply-To: <30193@nixpkgs.nixlore.dev>
References: <30193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30193#issuecomment-335015633
X-GitHub-Login: louiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, biboumi only store one file here: /var/lib/biboumi/biboumi.sqlite

It’s a file created by sqlite3, storing the whole database.

This is optional (if biboumi is compiled without the sqlite3 support), that’s why it’s nobody:nobody by default, in the case where biboumi doesn’t use any database.

In the future, biboumi might also be able to use postgresql too.
