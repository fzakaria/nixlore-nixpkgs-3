From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZooKeeper clustering broken on 19.03 due to /etc/hosts change
Date: Wed, 13 Mar 2019 13:31:49 +0000
Message-ID: <57566.c472422760@nixpkgs.nixlore.dev>
In-Reply-To: <57566@nixpkgs.nixlore.dev>
References: <57566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57566#issuecomment-472422760
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the purpose of the `127.0.1.1 $hostname` line? The sources I've found states the line is added to fix a quirk in gnome.

A lot of stuff needs hostname aliased to something. For instance, without that line on a DHCP-configured NixOS host with DNS a server that doesn't automap DHCP-issued hostnames to their addresses (e.g. most commercial home routers) firefox and emacs will hang for a while on startup trying to resolve hostname via DNS, some SMTP clients will hang and then complain about a wrong EHLO line, etc etc. See #47241, #36261 and all the linked PRs and issues.
