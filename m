From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add missing gohai derivation and fix dd-agent service unit
Date: Thu, 24 May 2018 09:57:44 +0000
Message-ID: <41015.c391658447@nixpkgs.nixlore.dev>
In-Reply-To: <41015@nixpkgs.nixlore.dev>
References: <41015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41015#issuecomment-391658447
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 If we're talking backports, there's technically a second issue with the dd-agent at the moment. The version of `iostat` in NixOS has a slightly different output than what it expects (which is fixed in newer versions of the agent). This causes runtime errors, too, but a different kind :)

I'll take a look at bumping the agent version but from a cursory glance it seems to be more involved than simply upping the version and updating the source. Should probably also file an issue for it ...

----

edit: issue already exists, #40103
