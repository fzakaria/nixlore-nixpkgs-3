From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] packagekit: 1.1.12 -> 1.1.13
Date: Sun, 12 Jan 2020 22:21:36 +0000
Message-ID: <77498.c573463787@nixpkgs.nixlore.dev>
In-Reply-To: <77498@nixpkgs.nixlore.dev>
References: <77498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77498#issuecomment-573463787
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ooh they just switched to meson sparkles

:sparkles:

(for folks following along, FYI this was done after the release of this version, so meson is for "next time" :smile_cat: )

> This looks interesting from the changelog
> 
> ```
>  - Add support for user services (Julian Andres Klode)
> ```
> 
> I believe that is this commit [hughsie/PackageKit@d9fe720](https://github.com/hughsie/PackageKit/commit/d9fe72020cb51179cefccf93e33f9cdab9ad0b37).
> The configure output had this:
> 
> ```
> systemd system unit dir:   /nix/store/1jjkn934bfhma9yayp3pvzdpznjj87lk-packagekit-1.1.13/lib/systemd/system/
> systemd user unit dir:     /nix/store/a23ym95iyzhszm4a6yj83dfcfsvjbdzj-systemd-243.3/lib/systemd/user
> ```

Eep, good catch. Thanks!

> 
> I notice in the build output with this PR there's a system unit installed but no user services.
> So I suspect because the directory for the user unit dir is writable it failed silently?

This doesn't appear to be the case, as nothing is installed when setting the directory somewhere it can write (as suggested below and in most recent commit).

> We should probably set `--with-systemduserunitdir`.

Pushed commit doing this!

> A better solution might be for them to use `--define-variable` in

Maybe submit an upstream PR? *friendly nudge* (assuming that seems like a good idea, couldn't say)

-----

Wasn't sure if we should point it to `$out/lib/systemd` or `$out/etc/systemd` or indeed perhaps elsewhere (so it can "discover" user services, which maybe is what it is trying for? (??)).  If it matters, or there are guidelines for this, I'm happy to be educated or pointed to where such is documented.  grep'ing for similar arguments elsewhere in-tree shows a mixed batch, so wasn't sure.  Thanks :).
