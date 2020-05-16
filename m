From: "jonaprieto" <jonaprieto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Sat, 16 May 2020 22:54:31 +0000
Message-ID: <87903.c629716337@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-629716337
X-GitHub-Login: jonaprieto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am still not sure how often the package index is updated either, I still think it is better to maintain our own package versions

I update the package-index every once in a while, without any periodicity. Unfortunately, some packages do not have any release, so we keep the last commit seen as their version. 

One may think to have one script to keep the package-index updated. It can not take longer. However, I have not found time to do that, to be honest.

> It's avoided because it means that the build graph cannot be determined statically, and you can't answer questions like "what attributes are available in `agdaPackages`?" without doing arbitrary fetches/builds. Practical implications include not working well with `--dry-run` and `nix-env(1)`. I'm afraid I don't know a pointer to a specific central discussion on this, but see e.g. [#24590 (comment)](https://github.com/NixOS/nixpkgs/issues/24590#issuecomment-291474018), [#11319 (comment)](https://github.com/NixOS/nixpkgs/pull/11319#issuecomment-167248770), [#87592 (comment)](https://github.com/NixOS/nixpkgs/issues/87592#issuecomment-627391267).
> 
> The approach I would suggest is to have a script (in Nix itself, or Python, or even just a bash script if you really want) that downloads the package index and extracts the package names, URLs and hashes to a JSON file; then you can construct `agdaPackages` from the underlying data with `builtins.fromJSON (builtins.readFile ./packages.json)`.

Agda-pkg may help you with that. Run the following commands, each command have their own flags, so check them with `--help`.

```bash
$ pip3 install agda-pkg
$ apkg init
$ apkg list
Library name         Latest version  URL
---------------------------------------------------------------------------------------------------------
agda-base            v0.2            https://github.com/pcapriotti/agda-base.git
agda-categories      v0.1            https://github.com/agda/agda-categories.git.
...
$ apkg info standard-library
{ 'cached': False,
  'default': True,
  'depend': [],
  'description': None,
  'editable': False,
  'fromGit': True,
  'fromIndex': True,
  'fromUrl': False,
  'include': 'src/',
  'index_path': PosixPath('/Users/jonaprieto/.apkg@agda-2.6.1/package-index/src/standard-library/versions/v1.3'),
  'installed': False,
  'keywords': [],
  'library': 'standard-library',
  'license': '',
  'origin': 'https://github.com/agda/agda-stdlib.git',
  'sha': '9f929b4fe28bb7ba74b6b95d01ed0958343f3451',
  'source_path': PosixPath('/Users/jonaprieto/.apkg@agda-2.6.1/package-sources/standard-library@v1.3'),
  'testedWith': [],
  'version': 'v1.3'}
```

> Hmmm, `package-index` seems to be a one-person project run by @jonaprieto, but still it's in the `agda` organisation, and it seems to receive updates every odd months. Also, since it's open, we can as well send PRs there. Then the non-Nix-using (part of the) Agda community can also profit.

Indeed.



> I personally don't see how `agda-pkg` will help, as I believe the main purpose of it is to download the git repos, which nix will do for us

Download git repos is one thing. Agda-pkg has more usages. See the documentation https://agda.github.io/agda-pkg/#/?id=usage-manual
If there is something you want to add, please add an issue, or PR.

BTW, someone a few weeks ago added something related to NixOS, you might be interested.

https://agda.github.io/agda-pkg/#/?id=using-with-nix-or-nixos
