From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-dock: init at 4.9.8
Date: Fri, 19 Apr 2019 22:40:22 +0000
Message-ID: <59244.c485030730@nixpkgs.nixlore.dev>
In-Reply-To: <59244@nixpkgs.nixlore.dev>
References: <59244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59244#issuecomment-485030730
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So at a glance there is a plugins system that wants to load them from a directory
> 
> ```
> /usr/lib/dde-dock/plugins/
> ```
> I think two most popular things to do in nixpkgs for this kind of thing are
> 
> 1. have it load from directory `/run/current-system/sw/lib/dde-dock/plugins`
> 2. load a directory from the value of an environment variable
>    I've used this one in practice
> 
> And possibly some others that I haven't thought of.

@worldofpeace I have patched the source to use the `DDE_DOCK_PLUGINS_DIR` environment variable to find plugins. The variable should then be set in the forthcoming desktop module.
