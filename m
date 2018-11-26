From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: add updateScript to passthru
Date: Mon, 26 Nov 2018 14:13:08 +0000
Message-ID: <50983.rc236269338@nixpkgs.nixlore.dev>
In-Reply-To: <50983.patch.56a0ed18d484@nixpkgs.nixlore.dev>
References: <50983@nixpkgs.nixlore.dev> <50983.patch.56a0ed18d484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50983#discussion_r236269338
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
> @@ -0,0 +1,362 @@
> [...]
> +        results = list(p.map(lambda pkg: _update(pkg, target), packages))
> +
> +    logging.info("Finished updating packages.")
> +
> +    # Commits are created sequentially.
> +    if args.commit:
> +        logging.info("Committing updates...")
> +        list(map(lambda x: _commit(**x), filter(bool, results)))

I find this easier to read:

```suggestion
  for result in results:
     if results:
        _commit(**result)
```

or if your really want code golfing:

```suggestion
[_commit(**result) for result in results if result]
```
