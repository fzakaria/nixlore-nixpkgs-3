From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Thu, 14 Mar 2019 13:55:26 +0000
Message-ID: <57519.c472865083@nixpkgs.nixlore.dev>
In-Reply-To: <57519@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#issuecomment-472865083
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should _not_ provide a different `/bin/sh` in the chroot, that's just asking for confusion and random shell script breakage. It should be the same shell (i.e. bash) as in a regular environment.

As pointed out in the original post, the reason for this is to *only* support the `/bin/sh -c something` case and ideally use an even smaller dummy-shell, that *only* supports that case but nothing else.

> I don't really like the name "chroot", something like "confine[ment]" or "restrict" seems better. Conceptually we're not providing a completely different filesystem tree but a restricted view of the same tree.

Ah, I'm already using `confinement` as a suboption, but I'll change that to `mode` and rename the whole option.

> What's the use case for `chroot.packages`? If a store path doesn't appear in the closure of the exec commands, then how would they even be able to find that path?

This is for getting additional store paths into the chroot, for example like this:

```nix
{
  systemd.services.someservice = {
    environment.CONFIG = someconfig;
    chroot.enable = true;
    chroot.packages = [ someconfig ];
    serviceConfig = { /* ... */ };
  };
}
```

> (BTW we probably should take the closure of the whole unit rather than just the exec commands, to handle things like `Environment` variables).

I *specifically* didn't want to use the whole unit, because it also contains stuff like `coreutils`, which I was trying to avoid during my sandboxing efforts to prevent applications from executing weird stuff I don't want to have.

However, I could implement that by adding another confinement mode that includes the whole unit.

> We should convert a few services (e.g. PostgreSQL) to use this. (That will also provide some validation.)

Unfortunately, PostgreSQL is a bit tricky to convert, because it uses `/tmp` for its socket. We could however bind-mount it to a different directory within the chroot.
