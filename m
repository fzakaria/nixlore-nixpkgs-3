From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Thu, 05 Apr 2018 03:39:26 +0000
Message-ID: <32045.c378811609@nixpkgs.nixlore.dev>
In-Reply-To: <32045@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#issuecomment-378811609
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been converting a number of services to use ```DynamicUser = true;``` instead of statically allocated users and I think this would be a good candidate. Unfortunately I don't have the required hardware to test this out but it would be awesome if we could work together on this here. What is required:

1. get rid of the static allocations in ids.nix
2. don't create any users
3. set ```serviceConfig.DynamicUser = true;```

Does this still work on your side? It should be perfectly fine with socket activation ref http://0pointer.net/blog/dynamic-users-with-systemd.html
