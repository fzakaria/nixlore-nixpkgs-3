From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide correct instructions how to upgrade Nix without nixpkgs.
Date: Tue, 30 Aug 2016 10:31:16 +0000
Message-ID: <17631.c243399104@nixpkgs.nixlore.dev>
In-Reply-To: <17631@nixpkgs.nixlore.dev>
References: <17631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17631#issuecomment-243399104
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A tiny bit out of context, but here is @edolstra feedback:

```
domenkozar: well, my objections still stand: 1) this adds yet another place where we hard-code Nix store paths; 2) the instructions would be misleading on NixOS or on any system where Nix is installed via a non-Nix mechanism (e.g. RPM) or in a multi-user installation
domenkozar: for RPM, you would end up with Nix in /usr/bin and /nix/store, and who knows which one would be used
```

I'll fix 1) and look into 2).
