From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "bash: /run/user/1000/env-vars: cannot overwrite existing file" when I start nix-shell
Date: Thu, 09 Apr 2020 23:16:22 +0000
Message-ID: <79651.c611797925@nixpkgs.nixlore.dev>
In-Reply-To: <79651@nixpkgs.nixlore.dev>
References: <79651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79651#issuecomment-611797925
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we can fix this by doing a `! [ -f "$NIX_BUILD_TOP/env-vars" ]` in dumpVars.

It sounds like this happens when you have the `noclobber` option set in bash.
