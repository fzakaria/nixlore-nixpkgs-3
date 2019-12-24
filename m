From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild --switch` too slow, tracking issue
Date: Tue, 24 Dec 2019 22:59:18 +0000
Message-ID: <57477.c568809160@nixpkgs.nixlore.dev>
In-Reply-To: <57477@nixpkgs.nixlore.dev>
References: <57477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57477#issuecomment-568809160
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil oh ok. It just title says "nixos-rebuild --switch is slow", so I put my 2cents...

Have you counted how many option declarations do you have in your configs (excluding base modules)? I see that minimal configuration takes 2.74s to evaluate, but your system takes 12s (excluding docs). Module system author says it is linear in number of modules+number of options+number of option declarations, which makes me wonder, what goes wrong.
