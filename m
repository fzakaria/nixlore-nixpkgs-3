From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg compatibility issues with password-store
Date: Sat, 14 Mar 2015 14:53:09 +0000
Message-ID: <6808.c80519886@nixpkgs.nixlore.dev>
In-Reply-To: <6808@nixpkgs.nixlore.dev>
References: <6808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6808#issuecomment-80519886
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GPG version used by password-store is determined at build time. If you want to use a different version, then you must add an override to `~/.nixpkgs/config.nix`:

```
{
  packageOverrides = super: let self = super.pkgs; in
  {
    pass = super.pass.override { gnupg = self.gnupg21; };
  };
}
```
