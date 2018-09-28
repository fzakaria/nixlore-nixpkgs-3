From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Fri, 28 Sep 2018 14:01:59 +0000
Message-ID: <38991.c425445388@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-425445388
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it just about the closure size? Or are there other reasons to prefer system locales?
> Currently on non-nixos systems, there's no good workaround. The options are:
> (a) overriding individual packages which are particularly broken, or
> (b) manually setting LOCALE_ARCHIVE_2_27 _somewhere_ in your system configuration

I have been scratching my head on this all day. I have nothing against setting an env variable (but it is not clear where to do it properly, and it makes things ugly for non-specialist user), but this is not the only problem: you are not even sure the right version of glibc-locale is even installed in nix (if you are on a non-nixos box). IMO, this goes against the philosophy of nix where dependencies should be automatically fetched. I know the wrapper solution is not ideal because it increases the closure size, but at least it is safe and works out-of-the-box without users having to manually tweak their environment. Otherwise, if e.g. I want to use perl, I must manually install glibc-locale and set the env var. Too much trouble. I agree with @timbertson that I would prefer a larger closure size to all this mess.
