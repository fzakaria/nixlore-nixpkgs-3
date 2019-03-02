From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Sat, 02 Mar 2019 22:09:24 +0000
Message-ID: <56720.c468965099@nixpkgs.nixlore.dev>
In-Reply-To: <56720@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-468965099
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst wow thank you *so* much!!

I'm assuming ALTER ROLE will remove permissions if existing permissions aren't listed?

> This option will never delete existing users or remove permissions, especially not when the value of this option is changed.

This is how mysql operates. While it isn't necessary to keep this behavior the exact same between mysql and postgres so long as properly documented... it would be nice if we could.

It's there an easy way to modify this so permissions won't be removed?
