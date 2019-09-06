From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: build with python3 by default
Date: Fri, 06 Sep 2019 08:31:49 +0000
Message-ID: <68110.rc321630281@nixpkgs.nixlore.dev>
In-Reply-To: <68110.patch.e4bc0e2b5f6b@nixpkgs.nixlore.dev>
References: <68110@nixpkgs.nixlore.dev> <68110.patch.e4bc0e2b5f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68110#discussion_r321630281
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -380,7 +380,6 @@ mapAliases ({
>    virtviewer = virt-viewer; # added 2015-12-24
>    vorbisTools = vorbis-tools; # added 2016-01-26
>    webkit = webkitgtk; # added 2019-03-05
> -  weechat-xmpp = weechatScripts.weechat-xmpp; # added 2018-09-06

Maybe?

```
weechat-xmpp = throw "weechat-xmpp has been removed as it doesn't receive
     any updates from upstream and depends on outdated Python2-based modules.";
```
