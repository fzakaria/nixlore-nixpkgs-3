From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Carnix: 0.6.1 -> 0.6.4
Date: Sat, 03 Feb 2018 10:41:50 +0000
Message-ID: <34363.c362797071@nixpkgs.nixlore.dev>
In-Reply-To: <34363@nixpkgs.nixlore.dev>
References: <34363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34363#issuecomment-362797071
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am bit worried about the file sizes that are getting bigger and bigger with each release of carnix:

```console
$ wc -l carnix-0.6.4/Cargo.lock carnix.nix
551 Cargo.lock
1508 carnix.nix
$ wc -c carnix.nix Cargo.lock
72813 carnix.nix
24678 Cargo.lock
```

Out of experience I know, that git does not like large generated text files.
Also nix will take longer to evaluate.
