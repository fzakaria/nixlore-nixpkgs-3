From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mono: init at 4.8
Date: Thu, 27 Apr 2017 21:00:00 +0000
Message-ID: <25230.c297837885@nixpkgs.nixlore.dev>
In-Reply-To: <25230@nixpkgs.nixlore.dev>
References: <25230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25230#issuecomment-297837885
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin I believe that it is reasonable to have different versions of `mono`. It is like having different versions of `jdk`. Developers that develop legitimately might need to target different versions of mono. Thus it would be fare in my mind to support most widely used versions of it in Nix. I consider most widely used currently: 4.6.2 and 4.8. Version 5.x is pretty unstable as far as I know and I guess will get upgrades instead of new packages. Following that same logic I might have chosen to upgrade existing `mono46` to something like `mono462` - that is true. The reason for my decision was that I wanted to avoid rebuilding other dependencies that already exist.

So, the bottom line, I think it would be a good strategy going forward for mono packages to support multiple "primary" versions that folks typically target.
