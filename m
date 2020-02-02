From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: fix install on macOS
Date: Sun, 02 Feb 2020 03:32:41 +0000
Message-ID: <79067.c581094653@nixpkgs.nixlore.dev>
In-Reply-To: <79067@nixpkgs.nixlore.dev>
References: <79067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79067#issuecomment-581094653
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should be able to use `wrapQtAppsHook` to not require the `nix-env` step, see https://nixos.org/nixpkgs/manual/#sec-language-qt and #54525

Thanks for pointing this out to me! It looks like that feature has no effect on macOS binaries installed in Applications. I'll look into fixing that.

EDIT: Actually, it looks like wrapQtAppsHook's automatic wrapping is ELF-specific [1]. I'll explicitly call wrapQtApp here as a workaround.

[1] https://github.com/NixOS/nixpkgs/blob/95c350736d9e420febc6861bd6237a3a2a8e4925/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh#L85
