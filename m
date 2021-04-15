From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapper machinery should produce a tiny compiled binary
Date: Thu, 15 Apr 2021 08:35:00 +0000
Message-ID: <23018.c820234496@nixpkgs.nixlore.dev>
In-Reply-To: <23018@nixpkgs.nixlore.dev>
References: <23018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23018#issuecomment-820234496
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This came up on stackoverflow again, from a Big Sur user. https://stackoverflow.com/questions/67100831/macos-shebang-with-absolute-path-not-working

From what I understand, it should suffice to create a C wrapper that behaves like

```bash
exec "$@"
```

Darwin does support multiple arguments in the shebang, so we can just prefix it when necessary.

```nix
let
  shebang = if stdenv.isDarwin then "#!${exec-helper}/bin/exec-helper " else "#!";
```

Fixing a script for darwin will be as simple as starting with

```nix
''
  ${shebang}${pythonWithPackages .....}
''
```
