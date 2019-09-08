From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Sun, 08 Sep 2019 06:35:54 +0000
Message-ID: <66277.c529174635@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-529174635
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Removing most docs in 4179ba0 lead to [success](https://hydra.nixos.org/build/100080112).

**Any comments?**  For example, is it easy to avoid building docs instead?  I plan to apply this work-around on other affected versions as well (as I hate these wasted expensive builds), though perhaps not by copy&paste but something like `if aarch64 then mapAttrs ... .overrideAttrs`
