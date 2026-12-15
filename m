From: "deckori" <deckori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: textual-dev: Whn adding in flake it doesnt use the flake python
Date: Tue, 15 Dec 2026 18:01:07 +0000
Message-ID: <505338.c7744725155@nixpkgs.nixlore.dev>
In-Reply-To: <505338@nixpkgs.nixlore.dev>
References: <505338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505338#issuecomment-7744725155
X-GitHub-Login: deckori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215180107.Qyj5RxqiU-26hakUBFzgxOW2SKP0JixYZJqxGb1gpdk@z>

Setting  

```bash
PYTHONPATH="$(python -c 'import site; print(":".join(site.getsitepackages()))')"
```

fixes the missing modules in textual's python environment.
