From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Sat, 23 May 2020 23:22:28 +0000
Message-ID: <84146.c633153136@nixpkgs.nixlore.dev>
In-Reply-To: <84146@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#issuecomment-633153136
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the options are currently problematic and I ended up creating a [custom `postStart` solution](https://github.com/jtojnar/nixfiles/blob/80e91e2fc23bbf99a762e5c56f084f9593929286/common/modules/postgres.nix#L51-L65) that handles the functionality I needed (just the initial creation of the databases with extensions, apps will handle schema migrations).

I have minor preference for `statements` with proper disclaimers over insufficient `ensure` options.

By the way, there was a PostgreSQL patch trying to add `CREATE DATABASE … IF NOT EXISTS` but it seems to have fizzled out: https://www.postgresql.org/message-id/flat/CAFcNs%2BpQZ4QzGF-mBy%3D6pkyw__E62inX9DubWu7y2goahvT9sA%40mail.gmail.com
