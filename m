From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network-manager: replace hardcoded path to ping
Date: Wed, 23 Mar 2016 14:35:01 +0000
Message-ID: <14155.c200370577@nixpkgs.nixlore.dev>
In-Reply-To: <14155@nixpkgs.nixlore.dev>
References: <14155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14155#issuecomment-200370577
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have a solution that satisfies both worlds -- as what user does NM usually run? If it's root or someone with raw network packet privileges, we can just replace path to ping in Nix store because we don't need SUID bit. For me at least it runs as root.
