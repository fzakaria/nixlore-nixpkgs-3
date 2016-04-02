From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container does not start after switching to 16.03
Date: Sat, 02 Apr 2016 15:00:38 +0000
Message-ID: <14381.c204730813@nixpkgs.nixlore.dev>
In-Reply-To: <14381@nixpkgs.nixlore.dev>
References: <14381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14381#issuecomment-204730813
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooooh, I think I found what this is.
The containers are spamming network interfaces that do not get cleaned up. Can you change your IPs in the configuration? It seems the ve-\* interfaces are left behind and then the IPs cannot be reused upon `nixos-rebuild switch`
