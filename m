From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Tue, 21 Aug 2018 12:07:28 +0000
Message-ID: <45003.c414651346@nixpkgs.nixlore.dev>
In-Reply-To: <45003@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#issuecomment-414651346
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do agree that we should try to homogenize things between scripted and networkd services. Would networkd still work fine if we were to set this option to "+" by default?

As it is:

- I feel like `ip.broadcast != ""`s are begging for that option to become `nullOr`.

- `Broadcast = optional`, I would think this should be `mkIf` or something.
