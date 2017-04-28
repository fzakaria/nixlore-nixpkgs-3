From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Fri, 28 Apr 2017 13:17:24 +0000
Message-ID: <25274.c297995056@nixpkgs.nixlore.dev>
In-Reply-To: <25274@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#issuecomment-297995056
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann I think you can open a new section about weechat at [Chapter 10. Package Notes](http://nixos.org/nixpkgs/manual/#chap-package-notes)

I'll do a bit of dreaming in this comment and you stop me when I go too far :P Also I'm interested to work on this myself, just for some things I'm too short on my skills.

(1) nixos module: maybe it would be worthwhile to also create a nixos module for weechat. eg
```
programs.weechat.enable = true;
programs.weechat.plugins = [ ... ];
programs.weechat.<other-options>...
```
(2) like with plugins it would be nice to have a variable to configure weechat to write logs in location other then ``$WEECHAT_HOME/logs``, we could add this as an argument like withPlugins

(3) configuring weechat: it would be also nice to be able to disallow weechat to write configuration. and create a nice way to configure weechat (eg. like i already do with neovim for example), we could add this as an argument like withPlugins

(4) work on weechat2nix script that will package weechat plugins
