From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Prosody service
Date: Thu, 04 Sep 2014 11:09:58 +0000
Message-ID: <3960.c54454254@nixpkgs.nixlore.dev>
In-Reply-To: <3960@nixpkgs.nixlore.dev>
References: <3960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3960#issuecomment-54454254
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the assertion, simply assert that the domain name is not null when the virtualdomain is enabled? You'd need a `type = with types; nullOr str;`.

Are you going to change those `if foo then "bar" else "";` to `optionalString foo "bar";`? Prettier :grin:.
