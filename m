From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs channel binary-cache-url still plain HTTP
Date: Fri, 09 Jan 2015 19:30:54 +0000
Message-ID: <5677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5677
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[cache.nixos.org](https://cache.nixos.org) now supports HTTPS under its own name, and the
`nixos` channels (except `nixos-13.10`) now list their
`binary-cache-url`s as https://cache.nixos.org:

```
% echo $(curl -Ls 'https://nixos.org/channels/nixos-14.04/binary-cache-url')
https://cache.nixos.org
% echo $(curl -Ls 'https://nixos.org/channels/nixos-14.12/binary-cache-url')
https://cache.nixos.org
% echo $(curl -Ls 'https://nixos.org/channels/nixos-unstable/binary-cache-url')
https://cache.nixos.org
```

However, the `nixpkgs-unstable` channel — which seems to be the
default for non-NixOS Nix installations — still uses unsecured HTTP
for its `binary-cache-url`:

```
% echo $(curl -Ls 'https://nixos.org/channels/nixpkgs-unstable/binary-cache-url')
http://cache.nixos.org
```

I request that
https://nixos.org/channels/nixpkgs-unstable/binary-cache-url be, if
possible, updated to use HTTPS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5677
