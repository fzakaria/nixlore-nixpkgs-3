From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: copy config file in 'prePatch' instead of 'preBuild'
Date: Wed, 22 Apr 2020 13:07:10 +0000
Message-ID: <85443.c617767865@nixpkgs.nixlore.dev>
In-Reply-To: <85443@nixpkgs.nixlore.dev>
References: <85443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85443#issuecomment-617767865
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure about this changes, but I think it is breaking with common usage. I would guess that most users are adding some provided patches from upstream and a custom configuration file.

By default, the patches were written against the _vanilla_ release version. Thus, by applying the patches first, they should work. The custom configuration file will then just replace the (potentially patched) config file.

However, if the custom configuration is applied at first, some patches are not compatible anymore because they are also adjusting the configuration file. This obviously fails, because it is no longer in its _vanilla_ state.

Furthermore, I think the argumentation is wrong. Afaik, the patch phase is run _before_ the build phase, not afterwards. The explained state in the commit message was already there before.

Would it be possible to revert this change?
