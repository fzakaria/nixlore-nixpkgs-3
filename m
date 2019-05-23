From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: patch away alembic dependency
Date: Thu, 23 May 2019 19:09:07 +0000
Message-ID: <59519.c495346945@nixpkgs.nixlore.dev>
In-Reply-To: <59519@nixpkgs.nixlore.dev>
References: <59519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59519#issuecomment-495346945
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But now I'm thinking, how is a user going to know that they need to use mautrix-telegram.alembic

Whenever you need `alembic` to run migrations for `mautrix-telegram` as this should be the only case where you need `alembic` with a dependency to the `mautrix-telegram` package, right?

> Also will hydra cache mautrix-telegram.alembic?

That's indeed a good question. I guess not (atm), but this should be fixable by `recurseIntoAttrs`, right?
