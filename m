From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.buildComposerProject2: speed up builds
Date: Sat, 02 Jan 2027 12:50:14 +0000
Message-ID: <610522.c8307213952@nixpkgs.nixlore.dev>
In-Reply-To: <610522@nixpkgs.nixlore.dev>
References: <610522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610522#issuecomment-8307213952
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting ! I was not aware of these details. Thanks for it !
> 
> Just one small remark:
> 
> > Run composer install offline in the install hook, as its network requests can't succeed in the sandbox.
> 
> Actually, Composer does not need network access here because the `vendor` directory is already present. That's why I removed the environment variable in the first place. Although it does not do any harm, I do not think we need to add it back... You know, less code is better code! 😉
> 
> That said, I would not block the PR over this if you feel it's worth keeping.

Sure, it can't succeed in the sandbox, but it still tries. `COMPOSER_DISABLE_NETWORK` is the only way to tell Composer to not even bother. It's not that big of a saving, but it's ~0.6s per build (many builds just take 2-3s in total). And witout it, it shows up in the build log as:

```
Filter list data could not be fetched from some sources (ignored per policy.ignore-unreachable); matches may be incomplete:
  - curl error 6 while downloading https://repo.packagist.org/packages.json: Could not resolve host: repo.packagist.org
```
