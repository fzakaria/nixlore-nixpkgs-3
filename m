From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] add more vim plugins and update
Date: Fri, 25 Oct 2019 01:07:11 +0000
Message-ID: <71954.c546159228@nixpkgs.nixlore.dev>
In-Reply-To: <71954@nixpkgs.nixlore.dev>
References: <71954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71954#issuecomment-546159228
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be a little tedious, but it helps with git history to follow https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs

Do one commit to update the current plugins, then do a commit for each plugin you're adding :)

the commits should look like:
```
vimPlugins: update
vimPlugins.ayu-vim: init at <ver>
....
```
it's tedious, but if a given commit needs to be reverted or cherry-picked, then it becomes a lot easier
