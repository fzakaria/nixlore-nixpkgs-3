From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] physfs: 3.0.1 -> 3.0.2
Date: Tue, 09 Apr 2019 00:43:50 +0000
Message-ID: <57937.c481058570@nixpkgs.nixlore.dev>
In-Reply-To: <57937@nixpkgs.nixlore.dev>
References: <57937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57937#issuecomment-481058570
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg is the dxx-rebirth failure on aarch64-linux expected?

@dtzWill did you run `nix-review pr 57937` on this? physfs is a pretty low level library so I'm guessing at least a few packages depend on it and it would be great to know none of them break.

EDIT: ran nix-review and had these results:
```
5 package failed to build:
love_0_7 love_0_8 love_0_9 rimshot vapor

16 package were build:
_90secondportraits allegro5 blobby duckmarines dwarf-fortress-packages.dwarf-fortress-full love love_11 mrrescue neverball orthorobot physfs sienna solarus solarus-quest-editor trigger warzone2100
```
I know that at least the 3 love package errors are completely unrelated to this and they are broken anyways. Unsure about rimshot or vapor.
