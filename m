From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: maintenance update and support RHEL 6 -like kernels
Date: Fri, 22 Dec 2017 13:49:32 +0000
Message-ID: <32954.c353601822@nixpkgs.nixlore.dev>
In-Reply-To: <32954@nixpkgs.nixlore.dev>
References: <32954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32954#issuecomment-353601822
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: could you perhaps use this script?
```
#!/usr/bin/env nix-shell
#! nix-shell -i sh -p git

version=2.26

cd $(mktemp -d)

echo "{ fetchpatch }: ["

git clone git://sourceware.org/git/glibc.git .
git fetch origin release/$version/master
git checkout release/$version/master

for commit in $(git log glibc-$version..release/$version/master | grep ^commit | cut -d' ' -f 2); do
    name="$commit.patch"
    url="https://sourceware.org/git/?p=glibc.git;a=patch;h=$commit"
    sha256=$(nix-prefetch-url --name "$name" "$url")
    cat <<EOF
(fetchpatch {
  url = "$url";
  sha256 = "$sha256";
  name = "$name";
})
EOF
done

echo "]"
```
It generates list of patches, fetched via `fetchpatch`, given glibc version. If `fetchpatch` is not available during bootstrap, it could use `fetchurl` instead.

You can also set glibc patch prefix just by counting these patches.
