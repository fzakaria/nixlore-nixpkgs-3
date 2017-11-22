From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven builds are not documented in nixpgs manual
Date: Wed, 22 Nov 2017 02:37:26 +0000
Message-ID: <19741.c346225816@nixpkgs.nixlore.dev>
In-Reply-To: <19741@nixpkgs.nixlore.dev>
References: <19741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19741#issuecomment-346225816
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reminder -- I'd run across this same problem and fixed it locally, but forgot to ever make a PR.  Done now as https://github.com/NixOS/mvn2nix-maven-plugin/pull/11.

However, that wasn't enough to get my test case working.  I actually ended up abandoning `mvn2nix` and wrote my own shell script, which I ran on the local maven repo after building the project outside of nix:
```bash
#!/usr/bin/env bash

#run 'mvn -Dmaven.repo.local=dir package' (note: *not* dependency:go-offline, that doesn't reliably download everything)
#then 'repo-to-fetchMaven.sh dir > repo.nix'

echo "{fetchMaven} :";
echo "";
echo "let";
echo "";

deps="";

for f in $(find $1 -type f -not -name \*.sha1 -not -name _remote.repositories | sort); do
    groupId=$(echo $(dirname $(dirname $(dirname $f))) | sed "s|^$1||" | sed "s|/|.|g");
    fName=$(basename $f);
    version=$(basename $(dirname $f));
    fNameNoExt=$(basename -s .signature $(basename -s .pom $(basename -s .jar $fName)));
    if echo $fNameNoExt | grep ".-${version}-" > /dev/null; then
        classifier=$(echo $fNameNoExt | sed -E "s/^.*-${version}-//");
        cls="      suffix = \"-$classifier\";
";
    else
        cls="";
    fi;
    artifactId=$(echo $fNameNoExt | sed -E "s/-${version}(-.*)?$//");
    type=$(echo $fName | rev | cut -d . -f 1 | rev);
    sha=$(sha512sum $f | cut -d " " -f 1);
    pkg=$(echo $(dirname $f) | sed "s|^$1||" | sed "s|/|_|g" | sed "s|\.|_|g")_$type;
    cat <<EOF
    $pkg = fetchMaven {
      groupId = "$groupId";
      artifactId = "$artifactId";
$cls      version = "$version";
      type = "$type";
      sha512 = "$sha";
    };
EOF
    deps="$deps $pkg";
done;

echo "";
echo "in";
echo "  [$deps ]";
echo "";
```
