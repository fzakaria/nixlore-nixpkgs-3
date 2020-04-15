From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Fix allowKeysForGroup not applying immediately
Date: Wed, 15 Apr 2020 21:07:47 +0000
Message-ID: <72056.c614280645@nixpkgs.nixlore.dev>
In-Reply-To: <72056@nixpkgs.nixlore.dev>
References: <72056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72056#issuecomment-614280645
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fix only fixed `activation`   but I think renewal still sounds broken to me!   if the unit is `RemainAfterExit=` then subsequent triggers by the `.timer` will not `start` the unit as it's already started! We should rever this ASAP
