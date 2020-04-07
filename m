From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xfce: add update script
Date: Tue, 07 Apr 2020 03:05:00 +0000
Message-ID: <84292.c610147156@nixpkgs.nixlore.dev>
In-Reply-To: <84292@nixpkgs.nixlore.dev>
References: <84292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84292#issuecomment-610147156
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updater can be made general enough to work for several other packages.

It basically does the following:

1. collect the available versions from the source repository
2. print the collected versions (for debugging)
3. (optionally) apply some transformation to the collected versions to make them compatible with the versions used in nixpkgs (for instance, tags in the Xfce git repository may be prefixed with the package name, and the prefix need to be removed)
4. sort the available versions in decreasing order
5. choose the first version that pass validation:
    - check if the version may be a development version
    - if the version IS unstable, skip it and give a warning about skipping a development version (for debugging)
    - if the version COULD BE unstable, take it and give a warning about taking a potential development version (for debugging)
    - if the version IS stable, take it
6. update the version and check sum in the nix expression for the package
7. print the git commands for adding and committing the modified files

Arguments may be used to parameterize the updater with options that would allow for instance choosing the method of collecting source versions, transforming the version, or checking if a version is unstable.

The updater could be moved to `maintainers/scripts` and it could be added to `all-packages.nix`. It wold be useful to update several packages.

@worldofpeace what is your opinion on this?
