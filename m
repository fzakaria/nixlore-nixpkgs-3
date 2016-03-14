From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the tool "nixos-typecheck" that can check an option declaration to:
Date: Mon, 14 Mar 2016 19:26:06 +0000
Message-ID: <13607.c196485751@nixpkgs.nixlore.dev>
In-Reply-To: <13607@nixpkgs.nixlore.dev>
References: <13607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13607#issuecomment-196485751
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ts468
I think you should have a look at
```
(import <nixos> {}).options.boot.consoleLogLevel.type
```
And expose anything you need this way.

From what I understand, making this as part of the module system adds overhead that every user will have to go through, while having an external tool add such overhead only when we are checking for correctness, such as within hydra, or with `nox-review`.
