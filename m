From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rethinkdb: 2.3.4 -> 2.3.5
Date: Mon, 26 Sep 2016 13:04:20 +0000
Message-ID: <18155.c249563459@nixpkgs.nixlore.dev>
In-Reply-To: <18155@nixpkgs.nixlore.dev>
References: <18155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18155#issuecomment-249563459
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens You are right. I should have mentioned this in my commit message. This is not just a version bump, it's also a bug fix. `rethinkdb dump` and `rethinkdb restore` commands (for backing up and restoring) require scripts that come with their official Python driver. This is why I had to package the driver `pythonPackages.rethinkdb` and wrap the `rethinkdb` command.
