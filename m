From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd: don't install home.conf example
Date: Sun, 19 Apr 2020 17:27:30 +0000
Message-ID: <85368.c616189633@nixpkgs.nixlore.dev>
In-Reply-To: <85368@nixpkgs.nixlore.dev>
References: <85368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85368#issuecomment-616189633
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How is this not deterministic?
> 
> Awkward wording on my end (I meant something closer to "unexpected", as nowhere in my config do I say "please put /home on a subvolume"), but if I set up my system in a certain way I don't want systemd to go ahead and say "nope that's wrong, here, do it my way". There's no need for a `/srv` on my non-server machines, and there's no reason for `/home` to be a subvolume. I'd have set it up that way if I desired it to be so.

That's fair. You can add the following to lines:

```
x     /home                  -    -    -     -           -
x     /srv                  -    -    -     -           -
```

to disable the default behavior. Otherwise it is handy if those directories are created with the right permissions/owner for majority of users.
