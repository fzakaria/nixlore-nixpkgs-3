From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs default version / outdated nodejs
Date: Fri, 19 Feb 2016 10:23:44 +0000
Message-ID: <13103.c186158781@nixpkgs.nixlore.dev>
In-Reply-To: <13103@nixpkgs.nixlore.dev>
References: <13103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13103#issuecomment-186158781
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, it doesn't make sense to include the libraries unless the language has a tested LTS release of their package. Haskell has stackackage which provides a single plane of packages that all work together. But node, ruby, python, even worse go will never have a single set of all their repository's packages that work together. Fighting to find that common set ourselves, most of the time without the help of the language's tools is a waste of time.

What we want in nix is specific overrides, for example that the v8 npm package depends on libv8. That way the user generating his npm2nix doesn't have to worry about system dependencies most of the time.
