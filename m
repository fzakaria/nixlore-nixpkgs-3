From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch: ignores file renames
Date: Mon, 02 Jan 2023 22:07:36 +0000
Message-ID: <32084.c1369239411@nixpkgs.nixlore.dev>
In-Reply-To: <32084@nixpkgs.nixlore.dev>
References: <32084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-1369239411
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I executed
```sh
nix-shell -p patchutils_0_4_2
```
then inside the shell:
```sh
wget 'https://github.com/teeworlds/teeworlds/commit/86d6687ef07f7f05457a7f67537b650656b13820.patch'
lsdiff e03553605b45c88f0b4b2980adfbbb8f6fca2fd6.patch
```
`lsdiff` outputs nothing, so this looks like an upstream issue, right? Did I invoke it correctly?
