From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: Make config an attribute set
Date: Tue, 06 Dec 2016 10:52:26 +0000
Message-ID: <20218.c265119922@nixpkgs.nixlore.dev>
In-Reply-To: <20218@nixpkgs.nixlore.dev>
References: <20218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20218#issuecomment-265119922
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, this is not a very convincing use case. If there are two modules that both modify Postfix's configuration in a way that could potentially conflict, then these modules need to to cooperate with each other, i.e. there needs to be a place that considers the options declared in those two modules and merges them into a proper configuration. This is a process that needs to be thought about and implemented, i.e. it doesn't come for free regardless of whether you represent `main.conf`  as a string or as a dictionary.

In your examle, you say:

>  you have two modules that configure a map for local_recipient_maps, module A sets services.postfix.extraConfig = "local_recipient_maps = $aliasmaps"; and module B sets services.postfix.extraConfig = "local_recipient_maps = proxy:unix:passwd.byname" then the setting will be the one that has been set as last option.

But NixOS modules don't work that way. A NixOS module that needs to affect Postfix doesn't set things directly in `main.conf`. Rather, it declares a set of config options, which will then be mapped to an implementation at a separate location, presumably the Postfix module.

Personally, I am not in favor of this PR because I don't see what problem it solves.
