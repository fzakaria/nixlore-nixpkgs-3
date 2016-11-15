From: "uwap" <uwap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: Make config an attribute set
Date: Tue, 15 Nov 2016 16:58:08 +0000
Message-ID: <20218.c260699652@nixpkgs.nixlore.dev>
In-Reply-To: <20218@nixpkgs.nixlore.dev>
References: <20218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20218#issuecomment-260699652
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: When you have two modules that configure a map for local_recipient_maps, module A sets services.postfix.extraConfig = "local_recipient_maps = $aliasmaps"; and module B sets services.postfix.extraConfig = "local_recipient_maps = proxy:unix:passwd.byname" then the setting will be the one that has been set as last option.

With attrsets module B could just say services.postfix.config.local_recipient_maps = ["proxy:unix:passwd.byname"]; and that would merge those two lists to one.
