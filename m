From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl suspend doesn't work as user
Date: Thu, 19 Sep 2019 22:33:46 +0000
Message-ID: <68462.c533333538@nixpkgs.nixlore.dev>
In-Reply-To: <68462@nixpkgs.nixlore.dev>
References: <68462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68462#issuecomment-533333538
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If somebody else has that problem a workaround is to set:
`  security.sudo.wheelNeedsPassword = false;`

and use the command:

> sudo systemctl suspend

Of course you can limit sudo without password only for that command somehow but that was good enough for me.
