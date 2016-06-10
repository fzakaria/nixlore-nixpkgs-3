From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default fonts configuration not working
Date: Fri, 10 Jun 2016 12:22:54 +0000
Message-ID: <16026.c225167888@nixpkgs.nixlore.dev>
In-Reply-To: <16026@nixpkgs.nixlore.dev>
References: <16026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16026#issuecomment-225167888
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With <alias binding="strong"> it works.

So this should be a priority issue.
This might be due to the setting files not being interleaved, so default and font-ultimate settings over 60 take precedence on `60-nixos-generic-alias.conf`.

My guess is that the `<prefer>` declaration in `65-wqy-zenhei.conf` is setting deja vu fonts as the most preferred font and the configuration.nix settings get a lower priority.

You can try to use `-s` flag to `fc-match` to see where the fonts set in `configuration.nix` appears in  the sorted list of matched fonts.

Maybe we should use `lndir` or `buildEnv` as suggested in #9110 to have interleaved font settings directory.
