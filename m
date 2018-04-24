From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Tue, 24 Apr 2018 11:13:59 +0000
Message-ID: <35464.c383894005@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-383894005
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My experience is that the gpg-agent socket launched at session start by systemd does not play well with user-set agents in gpg-agent.conf. If you have programs.gnupg.agent = true; in your configuration.nix file, removing it should solve your problem. (If you use nixpkgs on another linux distribution, systemctl disable gpg-agent.socket should do the trick).
