From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom, atom-beta: fixed #42730
Date: Sun, 01 Jul 2018 10:55:11 +0000
Message-ID: <42769.c401599169@nixpkgs.nixlore.dev>
In-Reply-To: <42769@nixpkgs.nixlore.dev>
References: <42769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42769#issuecomment-401599169
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a different error, with the problem being that nix-build only builds the derivation, but doesn't make it available in PATH. If you want that, you'd do:

```
git clone https://github.com/NixOS/nixpkgs.git && cd nixpkgs && git remote add synthetica https://github.com/Synthetica9/nixpkgs && git fetch synthetica && git checkout synthetica/atom-fix-42730 && nix-env -I . -i atom atom-beta
```
