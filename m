From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add missing dependency on gnugrep
Date: Sun, 03 May 2020 20:05:35 +0000
Message-ID: <86662.c623172663@nixpkgs.nixlore.dev>
In-Reply-To: <86662@nixpkgs.nixlore.dev>
References: <86662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86662#issuecomment-623172663
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change doesn't look like it should fix the issue. Did it actually fix it in practice?

The reason I don't think it fixes the issue is because the grep issue is a runtime dependency (in the wrapper script), and you added it as a buildInput only... but a buildInput doesn't end up as a runtime dependency unless there's a reference to it in one of the output artifacts.
This is described [in this nix pill](https://nixos.org/nixos/nix-pills/automatic-runtime-dependencies.html#idm140737320206512).

Because of that, I think you'll also want to add an explicit reference to the gnugrep derivation. Specifically, the following line could be changed to add the runtime reference:

https://github.com/NixOS/nixpkgs/blob/20eff68d97e0c8924f0bd9f62ce131230632a034/pkgs/applications/networking/browsers/chromium/default.nix#L186

If we change that to `${gnugrep}/bin/grep` instead of `grep`, that should result in the wrapper script having the full derivation path for grep, and thus result in the automatic runtime dependency stuff to pick up the need for gnugrep.
