From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option: --help fails to open the existing man page
Date: Mon, 27 Apr 2020 21:50:57 +0000
Message-ID: <86120.c620254685@nixpkgs.nixlore.dev>
In-Reply-To: <86120@nixpkgs.nixlore.dev>
References: <86120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86120#issuecomment-620254685
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops - I think this was caused by https://github.com/NixOS/nix/commit/8f186722a97882ba41330684f37bfe8b8637eba8. We need showManPage to look in MANPATH in case the manual is not in settings.nixManDir.
