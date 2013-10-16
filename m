From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove manualNixMachines. Change target name if you want to maintain it ...
Date: Wed, 16 Oct 2013 08:26:13 +0000
Message-ID: <1059.c26400505@nixpkgs.nixlore.dev>
In-Reply-To: <1059@nixpkgs.nixlore.dev>
References: <1059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1059#issuecomment-26400505
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your description doesn't really make sense. The way to disable generation of nix.machines is

```
environment.etc."nix.machines".enable = false;
```

But I agree that we should remove this option.

What we can also do is not generate nix.machines if buildMachines is empty. That way you still get the right environment variables for distributed builds.
