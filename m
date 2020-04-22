From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "st: copy config file in 'prePatch' instead of 'preBuild'"
Date: Wed, 22 Apr 2020 13:44:32 +0000
Message-ID: <85775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85775
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not mistaking, this previously merged PR has broken _common usage_ and the compatibility of patches. 

The following was my argumentation from the PR #85443, as @Mic92 recommended me to create a new PR.

> I'm not quite sure about this changes, but I think it is breaking with common usage. I would guess that most users are adding some provided patches from upstream and a custom configuration file.
>
> By default, the patches were written against the vanilla release version. Thus, by applying the patches first, they should work. The custom configuration file will then just replace the (potentially patched) config file.
>
> However, if the custom configuration is applied at first, some patches are not compatible anymore because they are also adjusting the configuration file. This obviously fails, because it is no longer in its vanilla state.
>
> Furthermore, I think the argumentation is wrong. Afaik, the patch phase is run before the build phase, not afterwards. The explained state in the commit message was already there before.

In a nutshell, this reverts that patches need to be compatible with the user's custom configuration. The user config will override the previously patched default configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85775
base-commit: e391c83f0fe383006c0172105166326b3c453e13
