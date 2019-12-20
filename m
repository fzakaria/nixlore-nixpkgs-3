From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Fix allowKeysForGroup not applying immediately
Date: Fri, 20 Dec 2019 09:05:20 +0000
Message-ID: <72056.c567849381@nixpkgs.nixlore.dev>
In-Reply-To: <72056@nixpkgs.nixlore.dev>
References: <72056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72056#issuecomment-567849381
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I just only noticed this PR. Please next time run the text suite (named `acme`) before merging though.
. This change seems to have broken automatic renewal due to the reload job for nginx not being able to retrigger due to `RemainAfterExit`


Fixed in https://github.com/NixOS/nixpkgs/pull/76052
