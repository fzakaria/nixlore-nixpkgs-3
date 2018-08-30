From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Re-add reverted Nix 2 syntax features
Date: Thu, 30 Aug 2018 07:03:57 +0000
Message-ID: <37693.c417211978@nixpkgs.nixlore.dev>
In-Reply-To: <37693@nixpkgs.nixlore.dev>
References: <37693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37693#issuecomment-417211978
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The largest inconvenience I can see is that this disables one-step upgrade from NixOS <= 17.09 to >= 18.09, as the abortion in `./default.nix` will block `nixos-rebuild` from evaluating nix in the first step.

Now, the build-time closure of nix itself probably won't use placeholders yet, so the abortion itself would be the only blocker (as only new nix gets built and then it's used for further evaluation), but I can't see how to easily enforce this, and support periods for <= 17.09 and >= 18.09 do **not** overlap anyway.  Therefore I'd just add a comment to https://github.com/NixOS/nixpkgs/blob/master/default.nix#L9 that they should switch to 18.03 to get nix2 before updating further.

EDIT: well, maybe we should generically suggest to upgrade only one release at a time, seeing that some users are likely to attempt even larger leaps https://github.com/NixOS/nixpkgs/issues/45685
