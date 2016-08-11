From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Parameterize postgres over user/group
Date: Thu, 11 Aug 2016 09:39:44 +0000
Message-ID: <17643.c239115504@nixpkgs.nixlore.dev>
In-Reply-To: <17643@nixpkgs.nixlore.dev>
References: <17643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17643#issuecomment-239115504
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really in favor of this because it introduces gratuitous incompatibility between NixOS systems. Having standardized user names seems preferable to me. More importantly, mixing the PostgreSQL user with another user account seems like a recipe for distaster. E.g., consider a script that does "pkill -u ${config.services.postgresql.user}" to get rid of PostgreSQL processes.
