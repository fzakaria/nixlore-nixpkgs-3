From: "ismell" <ismell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opendkim: unix domain sockets
Date: Mon, 30 Dec 2024 21:45:02 +0000
Message-ID: <27260.c2565945177@nixpkgs.nixlore.dev>
In-Reply-To: <27260@nixpkgs.nixlore.dev>
References: <27260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27260#issuecomment-2565945177
X-GitHub-Login: ismell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just bit me. Can we change the default umask in the `[service]`? The one thing I'm unsure of is if `opendkim-pre-start` will also run with that umask. We don't want the keys being readable by anyone in the group. So maybe writing a config with `UMask 0002` is better?
