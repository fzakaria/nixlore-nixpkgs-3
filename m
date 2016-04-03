From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs run via systemd [user] services see substantially different environment
Date: Sun, 03 Apr 2016 04:24:34 +0000
Message-ID: <7329.c204864947@nixpkgs.nixlore.dev>
In-Reply-To: <7329@nixpkgs.nixlore.dev>
References: <7329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7329#issuecomment-204864947
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get the ball rolling a tiny bit, I'll propose a possible solution - wrap every user systemd service with a wrapper script that runs `source ${config.system.build.setEnvironment};` - since this is what I end up doing manually to work around this.

I'm not sure if there would be any negative ramifications, or if there are any alternatives.
