From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP lib.duration: add basic duration functions
Date: Wed, 15 Aug 2018 14:38:05 +0000
Message-ID: <43852.c413218063@nixpkgs.nixlore.dev>
In-Reply-To: <43852@nixpkgs.nixlore.dev>
References: <43852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43852#issuecomment-413218063
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix is not a general purpose language. We absolutely should not be parsing durations in Nix code since this sort of thing slows down NixOS/Nixpkgs evaluation substantially. For specifying durations in NixOS options, I don't think we need much more than a set of multipliers (e.g. `timeout = 123 * lib.durations.minute`), or if you want to get superfancy, a duration type (e.g. `timeout = lib.durationFromMinutes 123`).
