From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `fprintd` prevents authentication with password in graphical applications
Date: Wed, 30 Dec 2026 18:22:54 +0000
Message-ID: <171136.c8230467846@nixpkgs.nixlore.dev>
In-Reply-To: <171136@nixpkgs.nixlore.dev>
References: <171136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171136#issuecomment-8230467846
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps anyone, reordering unix before fprintd also makes password authentication possible in i3lock, in addition to fingerprint authentication:

```nix
{
  security.pam.services.i3lock.rules.auth.fprintd.order =
    config.security.pam.services.i3lock.rules.auth.unix.order + 10;
}
```
