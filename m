From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-manual: Include all modules in documentation generation
Date: Sun, 23 Sep 2018 14:18:42 +0000
Message-ID: <47177.c423819933@nixpkgs.nixlore.dev>
In-Reply-To: <47177@nixpkgs.nixlore.dev>
References: <47177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47177#issuecomment-423819933
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea, but

- I think you can just add `modules` argument to the top of the whole expression and get the whole list of modules loaded by the current configuration.
- Hence, I expected this to simply add `++ optionals optionName modules` thing after `baseModules`, not to rewrite the whole attribute.

E.g. why did you go from `evalModules` back to `eval-config.nix` and remove all the stuff the old version did with `localSystem`?
