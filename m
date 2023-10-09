From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user-units can't be easily enabled/disabled per user
Date: Mon, 09 Oct 2023 18:38:13 +0000
Message-ID: <21460.c1753475511@nixpkgs.nixlore.dev>
In-Reply-To: <21460@nixpkgs.nixlore.dev>
References: <21460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21460#issuecomment-1753475511
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAICT this is still relevant?

Yep.

> Or, alternatively have an `installFor [ "user1" "user2" ]` that takes a list of user names and/or maybe the special keywords (as string) `systemUsers` or `normalUsers`

I like this one more -- wantedBy is orthogonal to which users the unit is enabled for.  The special-keywords 

I think a completed version of this would look something like:

```nix
systemd.services.foo = {
  # Choose who to enable the service for declaratively; the service will be instantiated
  # for these users and started on login (by default) or on boot (for users with linger enabled),
  # subject as always to wantedBy and similar settings.
  enableFor = [ "user1" "user2" ];  # list of users to enable the service for
  # enableFor = "systemUsers";  # or all system users
  # enableFor = "normalUsers";  # or all normal users
  # enableFor = "allUsers";  # or everyone
  # Control whether users can easily enable the service with `systemctl --user enable`
  # Note that this is not a security boundary; if this is off users can still enable it
  # on an individual basis using `ln -s`.
  allowUserEnable = true;
};
```

I'm honestly not sure if the latter setting should exist at all or if we should just unconditionally emit an `[install]` section.

I'm also not sure how `enableFor` would actually work under the hood. Normally you do that by writing symlinks into the user's `~/.config/systemd` directory. I don't know if there's somewhere you can put them outside ~ but still organized per user (i.e. not enabled for all users). It may be that `enableFor` is not practical apart from a very coarse `enableForAllUsers = true/false` knob, and for more fine-grained control we need to emit `[Install]` and then either manage the per-user settings mutably (with `systemctl --user enable`) or using `home-manager`.
