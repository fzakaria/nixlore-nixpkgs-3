From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow changing xdg-user-dirs with environment.etc
Date: Mon, 26 Aug 2019 18:38:18 +0000
Message-ID: <67389.c524977727@nixpkgs.nixlore.dev>
In-Reply-To: <67389@nixpkgs.nixlore.dev>
References: <67389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67389#issuecomment-524977727
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I just rebased a few moments ago to see if the issue was still happening. Here is the output

rev:bfcab9807440410715c0167b408b22faf39b8f9b
error: The unique option `environment.variables.XDG_CONFIG_DIRS' is defined multiple times, in:
 -\<nixpkgs>/nixos/modules/programs/environment.nix
 -\<nixpkgs>/nixos/modules/config/shells-environment.nix.

Sorry @worldofpeace, should have done that from the start. I can't seem to find anything in my configuration that changes anything. I will continue to fiddle with it, and if I find the cause I'll file a bug or pr if I can fix it.

edit: never mind, I haven't had time to look at this until now but it looks like I declared XDG_CONFIG_DIRS myself in one of my sessionVariables. I have them defined in multiple places so I didn't notice right away. So sorry for the false positive.
