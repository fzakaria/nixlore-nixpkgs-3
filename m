From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Datadog: update packages
Date: Thu, 25 Apr 2019 06:26:51 +0000
Message-ID: <59872.c486536205@nixpkgs.nixlore.dev>
In-Reply-To: <59872@nixpkgs.nixlore.dev>
References: <59872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59872#issuecomment-486536205
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check with `nix-shell -p nix-review --run 'nix-review pr 59872'`

```
these paths will be fetched (0.03 MiB download, 0.10 MiB unpacked):
  /nix/store/h2qzhwdbhxszlj8d15xf4ap85rghbk94-nix-review-2.0.0
copying path '/nix/store/h2qzhwdbhxszlj8d15xf4ap85rghbk94-nix-review-2.0.0' from 'https://cache.nixos.org'...
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/59872/head:refs/nix-review/1
remote: Enumerating objects: 687, done.
remote: Counting objects: 100% (687/687), done.
remote: Compressing objects: 100% (3/3), done.
remote: Total 1448 (delta 684), reused 685 (delta 684), pack-reused 761
Получение объектов: 100% (1448/1448), 547.15 KiB | 1.95 MiB/s, готово.
Определение изменений: 100% (997/997), завершено с 343 локальными объектами.
Из https://github.com/NixOS/nixpkgs
   4a11ce7f261..1011fae581e  master               -> refs/nix-review/0
 + 6af5f4c7804...eb299c01687 refs/pull/59872/head -> refs/nix-review/1  (принудительное обновление)
$ git worktree add /home/lf/.cache/nix-review/pr-59872/nixpkgs 1011fae581e1139ea4c9f3e479d604eb5669c5d9
Preparing worktree (detached HEAD 1011fae581e)
Распаковка файлов: 100% (18925/18925), готово.
HEAD сейчас на 1011fae581e Merge pull request #60142 from peterhoeg/u/rng
$ git merge --no-commit eb299c01687f879e373fd0b98cee5f6b71c6fb8a
Автослияние pkgs/top-level/all-packages.nix
Автоматическое слияние прошло успешно; как и запрашивали, остановлено перед выполнением коммита
$ nix build --no-link --keep-going --max-jobs 24 --option build-use-sandbox true -f /home/lf/.cache/nix-review/pr-59872/build.nix
[3 built, 8 copied (27.2 MiB), 3.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/59872
2 package were build:
datadog-agent datadog-process-agent

[0.0 MiB DL]
error: build log of '/nix/store/k2jy2xys21f7xqpaq15rcqcgzfxh4yc7-datadog-process-agent-6.11.0.drv' is not available

```
