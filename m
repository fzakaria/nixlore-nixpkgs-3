From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: fix types in reverse path assertion
Date: Wed, 18 Mar 2020 01:30:26 +0000
Message-ID: <82767.c600378819@nixpkgs.nixlore.dev>
In-Reply-To: <82767@nixpkgs.nixlore.dev>
References: <82767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82767#issuecomment-600378819
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The type of the checkReversePath option allows "strict" and "loose" as well as boolean values.

@thefloweringash I recommend to make that a comment straight on top of that assertion, because when I saw the diff I thought "that can be simplified to `cfg.checkReversePath -> kernelHasRPFilter`", and most people will think the same when scrolling by.
