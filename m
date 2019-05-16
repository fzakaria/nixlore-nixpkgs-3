From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add hook
Date: Thu, 16 May 2019 15:40:16 +0000
Message-ID: <61553.c493120497@nixpkgs.nixlore.dev>
In-Reply-To: <61553@nixpkgs.nixlore.dev>
References: <61553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61553#issuecomment-493120497
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be okay, but I am still hoping for a more robust solution to this. These kind of hooks tend to get bit rotted very quickly (for example the nix-buffer stuff).

Has anyone tried generating a compilation db with cmake? I was hoping something like this would *just* work:

```
nix run nixpkgs.stdenv.cc nixpkgs.cmake -c cmake -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
```
