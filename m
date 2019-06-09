From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] matrix-appservice-irc: init at 0.12.0
Date: Sun, 09 Jun 2019 19:31:08 +0000
Message-ID: <62864.c500238756@nixpkgs.nixlore.dev>
In-Reply-To: <62864@nixpkgs.nixlore.dev>
References: <62864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62864#issuecomment-500238756
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 wrote:
> I'm not sure either... I like the approach of the prometheus exporters module which did a pretty great job at generalising the integration of prometheus exporters without loosing the needed flexibility.

Now that you mention it, this approach seems nice indeed :+1: 

> Haven't looked at those yet, so I'm afraid I can't say too much about this. I guess that such a registry could contain an attribute set per HS with bridges to use and each bridge module defines which HS to use by an option, right?

I'm not sure whether it's possible to set an attribute on a dynamic reference (passed as an option).
Now that I'm thinking about it, users could always use NixOS containers to run multiple homeservers and associate bridges with each separately on the same machine.

> But no hurries here, I mainly wanted to ensure that we don't do the same work simultaneously. I don't expect you to package the slack integration, especially if it's not relevant for you anymore.

I'll let you take care of the Slack bridge :)
