From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] music-assistant: 2.10.16 -> 2.11.1
Date: Tue, 22 Dec 2026 21:40:57 +0000
Message-ID: <568727.c7968732300@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727#issuecomment-7968732300
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fastmcp-slim` does not provide `jev` optional:

```
nix-repl> python3Packages.fastmcp_4.optional-dependencies.jev
error:
       … while evaluating the attribute 'fastmcp_4.optional-dependencies.jev'
         at «string»:1:1:
            1| python3Packages.fastmcp_4.optional-dependencies.jev
             | ^

       … from the definition of 'fastmcp_4.optional-dependencies.jev'
         at /home/slyfox/dev/git/nixpkgs-staging/pkgs/development/python-modules/fastmcp_4/default.nix:62:5:
           61|     code-mode = fastmcp-slim.optional-dependencies.code-mode;
           62|     jev = fastmcp-slim.optional-dependencies.jev;
             |     ^
           63|     gemini = fastmcp-slim.optional-dependencies.gemini;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'jev' missing
```

What should be the fix? Drop it from `fastmcp_4` as well?
