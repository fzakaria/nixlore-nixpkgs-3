From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetworkManager nixos: add noDns option
Date: Mon, 07 May 2018 01:40:24 +0000
Message-ID: <39921.c386934848@nixpkgs.nixlore.dev>
In-Reply-To: <39921@nixpkgs.nixlore.dev>
References: <39921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39921#issuecomment-386934848
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Being able to set conflicting options like ```noDns``` and ```useDnsmasq``` isn't great. One option could be to an enum as you suggest with a ```system``` option that applies the logic currently in place for ```systemd-resolved``` and ```unbound```. The alternative is to get rid of the automatic detection and turn the dependency upside down so that setting ```dns``` to ```systemd-resolved``` automatically enabled it.
