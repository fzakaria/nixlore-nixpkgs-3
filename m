From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Move nix upgrading instruction to nixpkgs manual
Date: Fri, 01 Jul 2016 14:44:29 +0000
Message-ID: <16634.c229965519@nixpkgs.nixlore.dev>
In-Reply-To: <16634@nixpkgs.nixlore.dev>
References: <16634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16634#issuecomment-229965519
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On any nix installation it should work to find the /nix/store path of a recent nix, e.g. on Hydra, then `nix-store --realize` that path and `nix-env -i` it. Re-running the installation script will likely also work, and I'd personally expect you don't even need to remove `/nix` before that.
