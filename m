From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjo: init at 1.0.2
Date: Mon, 13 Apr 2020 17:01:58 +0000
Message-ID: <84938.r392280195@nixpkgs.nixlore.dev>
In-Reply-To: <84938@nixpkgs.nixlore.dev>
References: <84938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84938#pullrequestreview-392280195
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] checked license
- [x] build on NixOS unstable
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84938/build.nix
[5 built, 1 copied (357.1 MiB), 93.9 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84938
1 package built:
gjo
```
- [x] checked resulting binary
```
[nix-shell:~/.cache/nixpkgs-review/pr-84938/results/gjo/bin]$ gjo -p status=gjo name=gorilla
{
    "name": "gorilla",
    "status": "gjo"
}
```
A lot of go-packages seem to use
```
buildFlagsArray = [''-ldflags=
  -X main.version=v{version} -s -w
''];
```
or a variant thereof.
But I don't know enough about go-packaging in nixpkgs to judge whether it is required here or even for all packages.

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
