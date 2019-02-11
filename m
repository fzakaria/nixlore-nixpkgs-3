From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua: moving some package to the luarocks whitelist
Date: Mon, 11 Feb 2019 15:21:38 +0000
Message-ID: <55305.c462366568@nixpkgs.nixlore.dev>
In-Reply-To: <55305@nixpkgs.nixlore.dev>
References: <55305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55305#issuecomment-462366568
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently we let some wrong `chmod` into the build; the `chmod` command comes from `stdenv`'s `unpackPhase` (can be turned off via `dontMakeSourcesWritable`)
