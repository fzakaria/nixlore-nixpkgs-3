From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-repo: 2.68.1 -> 2.75
Date: Wed, 02 Dec 2026 06:34:52 +0000
Message-ID: <596177.c7337173201@nixpkgs.nixlore.dev>
In-Reply-To: <596177@nixpkgs.nixlore.dev>
References: <596177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596177#issuecomment-7337173201
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202063452.GO0UH0GllOfsN1JAuiISO1edaZemA5vQhr8tg7umIp0@z>

The 3 `tests.fetchRepoProject.*` failures in the `nixpkgs-review-gha` run above come from the builder environment. The update does not cause them. The log shows:

```
fatal: unable to detect ssh version (code=255, output=b'No user exists for uid 872480768\r\n')
```

`repo sync` runs `ssh -V` in `ssh.ProxyManager.__enter__`. OpenSSH stops when the build UID has no passwd entry, and auto-allocated UIDs have none. This code (`ssh.version()`, `_run_ssh_version()`) is identical in 2.68.1 and 2.74.1, so the current version fails in the same way on that runner.

On a builder with a normal `nixbld` setup, all 3 tests build with `--rebuild`, so the fixed-output hashes match:

- `tests.fetchRepoProject.manifest-demo-by-rev`
- `tests.fetchRepoProject.sel4test-by-tag`
- `tests.fetchRepoProject.sel4test-manifestName`
