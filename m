From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: add support for `keybase://` protocol
Date: Sun, 08 Jul 2018 12:38:35 +0000
Message-ID: <43196.c403284984@nixpkgs.nixlore.dev>
In-Reply-To: <43196@nixpkgs.nixlore.dev>
References: <43196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43196#issuecomment-403284984
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git-remote-keybase` is provided by `kbfs`, and it has to be a build input of `fetchgit` rather than a build input of your project. Try adding this to `all-packages.nix`:
```
  fetchkeybase = arg: (fetchgit arg).overrideAttrs (attrs: {
    nativeBuildInputs = attrs.nativeBuildInputs ++ [ kbfs ];
  });
```
Using `fetchkeybase` instead of `fetchgit` now fails with:
```
git-remote-keybase error: (1) stat /homeless-shelter/.local/share/keybase: no such file or directory
```
How would you like to provide your keybase key to `fetchkeybase`?

Alternatively you can manually clone your keybase repo without Nix, and use the local path as the `src` attribute.
