From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Qt: Do not require mkDerivation
Date: Mon, 14 Oct 2019 10:51:50 +0000
Message-ID: <71089.c541608501@nixpkgs.nixlore.dev>
In-Reply-To: <71089@nixpkgs.nixlore.dev>
References: <71089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71089#issuecomment-541608501
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By port #70691 you mean qtbase setup hook checks for the presence of wrapQtAppsHook?

@worldofpeace Something like that. I'm not sure what the best option is: check for presence, or include by default. I like the idea of doing the right thing by default (including wrapQtAppsHook), but I know that trying to be "magic" often makes things difficult to understand. On the other hand, it is always possible to set `dontWrapQtApps` to disable the magic.
