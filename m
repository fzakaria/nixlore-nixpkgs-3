From: "greenm01" <greenm01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Thu, 26 Oct 2023 23:07:29 +0000
Message-ID: <80936.c1782031445@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1782031445
X-GitHub-Login: greenm01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm encountering this exact same error almost 4 years later.....

I followed the rabbit hole on this thread and solved the problem as so:

The issue was an out of date home-manager flake in ~/.config/home-manager

nix flake update
home-manager switch

Boom, problem solved!
