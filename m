From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] linux: translate kernel config to structured config
Date: Tue, 05 Jan 2016 16:32:45 +0000
Message-ID: <12158.c169052149@nixpkgs.nixlore.dev>
In-Reply-To: <12158@nixpkgs.nixlore.dev>
References: <12158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12158#issuecomment-169052149
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, `manual-config.nix` already has some support for passing a kernel config as an attribute set. At least I see lines like

```
    config = { CONFIG_MODULES = "y"; CONFIG_FW_LOADER = "m"; };
```

We should probably unify `manual-config.nix` and `generic.nix` but that's probably a separate issue.
