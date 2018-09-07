From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation changes have made undocumented, breaking changes to NixOS
Date: Fri, 07 Sep 2018 19:24:31 +0000
Message-ID: <46320.c419540830@nixpkgs.nixlore.dev>
In-Reply-To: <46320@nixpkgs.nixlore.dev>
References: <46320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46320#issuecomment-419540830
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Actually not. 

> https://github.com/NixOS/nixpkgs/issues/46320#issuecomment-419538451 So in the short term...

I can do a version of that but without the need for `resolvedLocalSystem`. `localSystem` will default to `{ inherit (config.nixpkgs) system; }` and override `system`. This is the "one way" and thus cycle-less version of https://github.com/NixOS/nixpkgs/commit/4fe289860888668956b7e79e24efeb101c2f51d1, which should avoid the infinite recursion problems, and also avoid the double-default problems which you hit.
