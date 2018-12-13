From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk11_headless: fix the build on amd64
Date: Thu, 13 Dec 2018 10:15:40 +0000
Message-ID: <51860.c446914810@nixpkgs.nixlore.dev>
In-Reply-To: <51860@nixpkgs.nixlore.dev>
References: <51860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51860#issuecomment-446914810
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this work?

```nix
{
  # ...
  configureFlags = lib.escapeShellArgs [
    "foo"
    "bar"
    "baz"
  ];
  # ...
}
```
