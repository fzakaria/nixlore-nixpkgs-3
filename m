From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.buildComposerProject2: speed up builds
Date: Sat, 02 Jan 2027 12:21:57 +0000
Message-ID: <610522.c8306709101@nixpkgs.nixlore.dev>
In-Reply-To: <610522@nixpkgs.nixlore.dev>
References: <610522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610522#issuecomment-8306709101
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting ! I was not aware of these details. Thanks for it !

Just one small remark:

> Run composer install offline in the install hook, as its network requests can't succeed in the sandbox.

Actually, Composer does not need network access here because the `vendor` directory is already present. That's why I removed the environment variable in the first place. Although it does not do any harm, I do not think we need to add it back... You know, less code is better code! 😉

That said, I would not block the PR over this if you feel it's worth keeping.
