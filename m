From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python: add pythonRemoveTestsDirHook
Date: Mon, 02 Mar 2020 18:45:34 +0000
Message-ID: <81538.c593555743@nixpkgs.nixlore.dev>
In-Reply-To: <81538@nixpkgs.nixlore.dev>
References: <81538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81538#issuecomment-593555743
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that we're talking about hooks, I started off a hook that would remove requirements from a wheel [master...FRidh:python-deps-hook](https://github.com/NixOS/nixpkgs/compare/master...FRidh:python-deps-hook), that way it should work regardless of where the dependency is listed. It's not functioning (need to look further into zipfile class) but it shows the idea.

For packages that over-pin, I think this is great, but it still leans more on having tests to verify that a package set is still valid. (Overall, this is still needed. Testing is mostly orthogonal)

It would remove a lot of pain around use-cases where `substituteInPlace/sed` is used to do exactly this
