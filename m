From: "vincentarelbundock" <vincentarelbundock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librepaper: init at 0.0.107
Date: Fri, 01 Jan 2027 22:05:36 +0000
Message-ID: <608691.c8292046325@nixpkgs.nixlore.dev>
In-Reply-To: <608691@nixpkgs.nixlore.dev>
References: <608691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608691#issuecomment-8292046325
X-GitHub-Login: vincentarelbundock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @drupol, thanks so much for doing this, it's really nice to see LibrePaper heading to nixpkgs! I built your branch on x86_64 Linux, and the CLI, the editor bridge and the desktop app all run well.

I have just one request. `nix-update` won't touch the loro, quarto, weavon and latexml downloads, and our web build doesn't notice when they fall behind `assets.lock`. A future update could then build fine but break LaTeX or Quarto in the browser. Could you add this after the `cp` lines in `configurePhase`? I tried it in the build: it passes with the current pins and fails with a stale one.

```nix
# Fail when a pin above no longer matches assets.lock.
awk '$1 ~ /^loro-codemirror\// { print $4 "  web/vendor/" $1 }
     $1 ~ /^(quarto\.js|weavon\.js|latexml-glue\.json)$/ { print $4 "  web/glue/" $1 }
     $1 ~ /^(quarto|latexml)\.wasm$/ { print $4 "  web/wasm/" $1 }' assets.lock \
  | sha256sum --check --strict
```

Everything else looks great to me. Thanks again!
