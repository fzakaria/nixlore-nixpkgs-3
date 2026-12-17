From: "Aigeruth" <Aigeruth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: fix backup permissions
Date: Thu, 17 Dec 2026 21:04:14 +0000
Message-ID: <603753.c7820899893@nixpkgs.nixlore.dev>
In-Reply-To: <603753@nixpkgs.nixlore.dev>
References: <603753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603753#issuecomment-7820899893
X-GitHub-Login: Aigeruth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we just delete this functionality? I do not use it myself and it has often issues nobody notices for a while...

I don't mind if it gets deleted. I just noticed that it's there, so I tried it. It doesn't fully match my backup flow, but I wanted to be a good citizen and contribute this change back.

I'd say the `oneshot` service is useful to produce a _safe_ SQLite backup, but the non-configurable and always enabled timer isn't ideal.
