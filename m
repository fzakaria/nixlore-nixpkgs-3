From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flamegraph: 2017-07-01 -> 2019-02-16
Date: Tue, 15 Oct 2019 22:29:08 +0000
Message-ID: <70876.c542431845@nixpkgs.nixlore.dev>
In-Reply-To: <70876@nixpkgs.nixlore.dev>
References: <70876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70876#issuecomment-542431845
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When overriding an entire phase, it's best practice to call pre- and post- hooks in case they are needed later on.

```nix
installPhase = ''
  runHook preInstall
  [...]
  runHook postInstall
'';
```
