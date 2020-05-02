From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doas: init
Date: Sat, 02 May 2020 00:59:28 +0000
Message-ID: <86488.rc418803310@nixpkgs.nixlore.dev>
In-Reply-To: <86488.rc418801108@nixpkgs.nixlore.dev>
References: <86488@nixpkgs.nixlore.dev> <86488.rc418801108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86488#discussion_r418803310
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -67,6 +67,7 @@ in
>    deluge = handleTest ./deluge.nix {};
>    dhparams = handleTest ./dhparams.nix {};
>    dnscrypt-proxy2 = handleTestOn ["x86_64-linux"] ./dnscrypt-proxy2.nix {};
> +  doas = handleTestOn ["x86_64-linux"] ./doas.nix {};

Without this, would it attempt to run tests on `darwin` if available? I was under that impression, but if it's unnecessary, I can definitely remove it. A brief search didn't lead me to any documentation on when I should use `handleTestOn` vs `handleTest`.
