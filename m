From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH is polluted when setting nix.nixPath
Date: Sat, 05 Dec 2020 17:40:57 +0000
Message-ID: <55273.c739325864@nixpkgs.nixlore.dev>
In-Reply-To: <55273@nixpkgs.nixlore.dev>
References: <55273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55273#issuecomment-739325864
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I discovered that this change introduced inconsistent behavior, and is therefore even breaking for new users of `nix.nixPath`. Login as `root` and the added [line for `environment.extraInit`](https://github.com/NixOS/nixpkgs/commit/f3a114e088658786cfd5de5b2aa3e7cba9e96c64#diff-01dd4769fdc53d565b70bcaf8ecedd5beaa94fd0c6cf71edb2b27914e077e3beR449) takes effect, login as a regular user, and it does not.

I've spent a lot of time searching where the difference could come from, but I am at loss here.

There are only two places where `environment.sessionVariables` is even used:
1. [system.build.pamEnvironment](https://github.com/NixOS/nixpkgs/blob/e7fe577d9803885d1191c6612b95c246cb605dde/nixos/modules/config/system-environment.nix#L98)
2. [environment.variables](https://github.com/NixOS/nixpkgs/blob/e7fe577d9803885d1191c6612b95c246cb605dde/nixos/modules/config/shells-environment.nix#L166)

`system.build.pamEnvironment` is used exactly once outside of desktop managers, namely for [creating a pam service configuration](https://github.com/NixOS/nixpkgs/blob/302df2a9a1263f10b188058759b3285fd7649595/nixos/modules/security/pam.nix#L478). I cannot see how exactly this interacts with login and how it may lead to the difference, it is really confusing. `environment.sessionVariables` end up in the `system.build.setEnvironment` script as part of `environment.variables`. Note how `extraInit` comes [afterwards](https://github.com/NixOS/nixpkgs/blob/e7fe577d9803885d1191c6612b95c246cb605dde/nixos/modules/config/shells-environment.nix#L193)! It sounds improbable that `extraInit` triggers for `root` but no one else. So maybe it has something to do with `pam`?
