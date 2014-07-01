From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell: `.hdevtools.sock' has an unsupported type
Date: Tue, 01 Jul 2014 13:45:35 +0000
Message-ID: <3148.c47657435@nixpkgs.nixlore.dev>
In-Reply-To: <3148@nixpkgs.nixlore.dev>
References: <3148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3148#issuecomment-47657435
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't care about being able to do `nix-build` on your project, you can just leave out the `src = ./.`. Otherwise, try this hack:

```
src = if lib.inNixShell then null else ./.;
```

This prevents nix-shell from copying the current directory to the Nix store.
