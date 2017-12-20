From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pkgs.nixos function
Date: Wed, 20 Dec 2017 10:52:16 +0000
Message-ID: <32422.c353031323@nixpkgs.nixlore.dev>
In-Reply-To: <32422@nixpkgs.nixlore.dev>
References: <32422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32422#issuecomment-353031323
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp, thanks for the review. I have taken the liberty to simplify it further, based on the insights:
 - `system` can not be changed without changing the `system` everywhere in `self`, so that must be set when evaluating nixpkgs. This was a bug.
 - If you want to use `config` or `options` directly, you should probably be writing a module anyway. People with very weird requirements can expose these terms in `build` if they must, or use eval-config directly.

As a result I believe the interface is simpler, correct and equally powerful.

    > (pkgs.nixosEvaluate { fileSystems."/".device = "_"; boot.loader.grub.enable = false; }).toplevel
    «derivation ...
