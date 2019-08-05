From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make nixos.stateVersion mandatory
Date: Mon, 05 Aug 2019 15:17:09 +0000
Message-ID: <65314.c518277248@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314#issuecomment-518277248
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But then again, figuring out per-module `stateVersion` will take some time, likely with an RFC, and until that point users who don't have the global `stateVersion` set are at risk of breakage

Yes. Which is why I think for now we should just copy-paste the warning from 1f0b6922d3c2de3da235a7075d0d3cb9255b7cd7 (maybe with minor modifications describing what will break if they won't set it) to all the modules that actually depend on `stateVersion`. Users that don't have those modules enabled won't feel a thing, the rest could be affected by the issue, so, I say, let them see it.

Thoughts?
