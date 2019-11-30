From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.rpy2: 2.9.5 -> 3.2.2
Date: Sat, 30 Nov 2019 10:25:45 +0000
Message-ID: <74537.c559943032@nixpkgs.nixlore.dev>
In-Reply-To: <74537@nixpkgs.nixlore.dev>
References: <74537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74537#issuecomment-559943032
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can run just that one test like this:

```
nix-build -E 'with (import ./. {}); sage.tests.override { files = [ "src/sage/matrix/matrix_space.py" ];}'
```
