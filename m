From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for reloadable services
Date: Sat, 17 Sep 2016 15:07:41 +0000
Message-ID: <1988.c247779639@nixpkgs.nixlore.dev>
In-Reply-To: <1988@nixpkgs.nixlore.dev>
References: <1988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1988#issuecomment-247779639
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually do it that way:
- systemd service which runs binary (restarted when binary chances)
- systemd service which keeps configuration (restarted when configuration changes, also triggers binary service to reload)
