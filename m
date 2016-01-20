From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dwarf Fortress updates
Date: Wed, 20 Jan 2016 12:36:57 +0000
Message-ID: <12339.c173192033@nixpkgs.nixlore.dev>
In-Reply-To: <12339@nixpkgs.nixlore.dev>
References: <12339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12339#issuecomment-173192033
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I like this a bit better than the `extraPackages`, although you had my hopes up after looking at that `nullOr` option, haha. :wink: 

I just tried this, and it works great. I'm still working to understand how the build works, exactly, though.

One thing I've noticed, is we are dumping files right to the root of the nix store, and using them. Is that acceptable? It doesn't seem conventional. For example, `/nix/store/72hrmjjyfjbzd6vvj0x0y7rb57q7bxwc-dwarf-fortress-0.42.05/bin/dwarf-fortress` sources `/nix/store/81gradjp85k0by33nid57jzyf73dlwsy-dwarf-fortress-init.in`.

By the way, those *.in files I named as such to signify that they were templates to be processed via the `substitute` command. Probably any file that's no longer a template or already processed should be renamed.
