From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installShellFiles: init
Date: Thu, 25 Jul 2019 07:38:53 +0000
Message-ID: <65211.c514934008@nixpkgs.nixlore.dev>
In-Reply-To: <65211@nixpkgs.nixlore.dev>
References: <65211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65211#issuecomment-514934008
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested what happens with a multi-output derivation, and it appears to work just fine, because it seems that `share/man` gets moved into the `man` output (if it exists) in a default `preFixup` hook, meaning my hook doesn't need to care about the possibility of a `man` output.

That said, I'm thinking I should probably just go ahead and use `${!outputMan}` and `${!outputDevman}` after all instead of relying on that `preFixup` hook.
