From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser will not launch
Date: Wed, 08 Feb 2017 22:02:47 +0000
Message-ID: <22550.c278476313@nixpkgs.nixlore.dev>
In-Reply-To: <22550@nixpkgs.nixlore.dev>
References: <22550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22550#issuecomment-278476313
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then run:

```
> nix-env --always -u '*'
```

This should update all your packages to unstable versions. `--always` updates even packages that don't have a version bump but have hash changed (so it may be a bump of dependency or an actual change in the package -- we don't have separate concept of Arch's package revision).

BTW, I've checked and it seems that qutebrowser is indeed broken on stable. I'll backport a fix shortly.
