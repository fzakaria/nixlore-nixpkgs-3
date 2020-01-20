From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.*: Assertion against building for Darwin
Date: Mon, 20 Jan 2020 18:15:45 +0000
Message-ID: <77952.c576384242@nixpkgs.nixlore.dev>
In-Reply-To: <77952@nixpkgs.nixlore.dev>
References: <77952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77952#issuecomment-576384242
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm yeah, I now changed it so:
- It only prevents build for darwin, instead of only allowing for linux
- It uses `meta.badPlatforms` instead of an assertion
