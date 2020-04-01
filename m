From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Wed, 01 Apr 2020 14:14:27 +0000
Message-ID: <61923.c607275054@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-607275054
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke my configuration: I have `services.gitea.user = "git"`, but `services.gitea.database.user` is at its default value (`gitea`), and `services.gitea.database.createDatabase = true`.

After upgrade to 19.09, it says "services.gitea.database.user must match services.gitea.user if the database is to be automatically provisioned". :(

I know I'm late to the party, but... For me, this is clearly a regression. And this change wasn't even mentioned in release notes.

Also, this change overloads  the `createDatabase` option: now it means not only "create database", but "use peer authentication" as well. This is the root of my problem, and it looks like a bad idea overall.
