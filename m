From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos system-activation: support activation scripts run in a user context
Date: Sun, 07 Oct 2018 12:07:51 +0000
Message-ID: <47898.c427648312@nixpkgs.nixlore.dev>
In-Reply-To: <47898@nixpkgs.nixlore.dev>
References: <47898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47898#issuecomment-427648312
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right. Based on the definition it seems it will run on every login. 

That's not entirely true. The system level activation scripts do run on every boot, but the user context scripts are only triggered for users logged in (we get a list of active sessions from logind).

> I’m just not sure why we need the concept of a user activation script when a one shot user unit works just the same. 

That's how it's implemented - as a oneshot unit. We still need a way to trigger it though so that is what the system level activation script handles.

> This is in contrast to system activation scripts which aren’t typically implementable as systemd units.

Well, it's actually moving that way - @jameysharp has done some nice work in https://github.com/NixOS/nixpkgs/pull/47563.
