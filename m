From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iodine service: add client mode implimentation
Date: Sun, 27 Mar 2016 01:23:29 +0000
Message-ID: <14222.c201967271@nixpkgs.nixlore.dev>
In-Reply-To: <14222@nixpkgs.nixlore.dev>
References: <14222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14222#issuecomment-201967271
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm 

This is my solution:

The old configuration is 100% backwards compatible. If the old broken client option was set to false, then a warning is thrown. This is because `services.iodined` is renamed to `services.iodine.server` and all the options stay the same (except for the removed `services.iodined.client` boolean).

As for the new configuration, a single server may be enabled and specified with `services.iodine.server` and any number of client services can be spawned through `servies.iodine.clients`.
