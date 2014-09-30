From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add recursive directory substitution support to substituteAll
Date: Tue, 30 Sep 2014 08:28:58 +0000
Message-ID: <4145.c57282138@nixpkgs.nixlore.dev>
In-Reply-To: <4145@nixpkgs.nixlore.dev>
References: <4145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4145#issuecomment-57282138
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I make it accept a list, would it also be better to move this into another function (`substituteAllIn` or something like that)? That would also avoid mass rebuild, then. Also, I think of leaving an ability to have subdirectories in file list -- for example, my nginx configuration would benefit from having a file list (to filter out .git directory, which I move out manually now), but I have statements in nginx.conf like `include server/*` and dovecot has a lot of files in conf.d usually which it also includes with a wildcard. Listing all files explicitly can be better, though -- for example, for temporarily "removing" pieces of modular configuration. What do you think?
