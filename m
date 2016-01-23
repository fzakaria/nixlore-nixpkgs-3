From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not gpg-sign git commits as git doesn't find `gpg`
Date: Sat, 23 Jan 2016 19:15:25 +0000
Message-ID: <12551.c174213498@nixpkgs.nixlore.dev>
In-Reply-To: <12551@nixpkgs.nixlore.dev>
References: <12551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12551#issuecomment-174213498
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did that exactly one comment above yours, but well, here we go again:

``` bash
$ nix-shell -p gnupg1compat
$ gpg --list-keys mail@beyermatthias.de
gpg: error reading key: Kein öffentlicher Schlüssel
```

With english locale:

``` bash
$ gpg --list-keys mail@beyermatthias.de
gpg: error reading key: No public key
```

---

Without `gnupg1compat`:

``` bash
$ gpg --list-keys mail@beyermatthias.de
The program ‘gpg’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.gnupg1
  nix-env -iA nixos.gnupg1orig
```
