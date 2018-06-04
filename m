From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker has go in its closure, causing a huge closure size increase
Date: Mon, 04 Jun 2018 00:15:55 +0000
Message-ID: <41152.c394204146@nixpkgs.nixlore.dev>
In-Reply-To: <41152@nixpkgs.nixlore.dev>
References: <41152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41152#issuecomment-394204146
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good day.

Solved after #41435 merging.
Closure became:
```
nix path-info -S /nix/store/709yj1wgrndlxh7jkpqzv3ds2cqgqdi0-docker-18.03.1-ce
/nix/store/709yj1wgrndlxh7jkpqzv3ds2cqgqdi0-docker-18.03.1-ce	  766235168
```

Go itself had huge closure increase on introduction of Go 1.10.
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.go.x86_64-linux#tabs-charts
