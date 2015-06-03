From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nearly all tests: added meta section
Date: Wed, 03 Jun 2015 23:56:39 +0000
Message-ID: <8163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8163
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added meta sections to most tests so that later one can add support in hydra to write emails on failed tests.

what is still missing:
- installer.nix
- networking.nix

what are btw the most important tests.
# status
- i've tested all the changed tests if they still evaluate using --dry-run and they do.
- also added the kexec.nix test to release.nix as someone forgot that...
# convert.sh

<pre>
#!/run/current-system/sw/bin/bash
list=$(cat ../../lib/maintainers.nix | grep @)
for i in `ls *.nix`; do
  echo "------------- $i -------------";
  contribs=$(git log --format="%aE" $i | sort | uniq)
  for c in $contribs; do
    m=$(cat ../../lib/maintainers.nix | grep @ | grep $c | awk '{print $1}' | sort | uniq)
    con+=$m
    con+=" "
  done
  echo "  meta = with pkgs.stdenv.lib; {"
  echo -n "    maintainers = [ "
  echo -n $con
  echo " ];"
  echo "  };"
  con=""
done

------------- avahi.nix -------------
  meta = with pkgs.stdenv.lib; {
    maintainers = [ eelco chaoflow wizeman ];
  };
------------- bittorrent.nix -------------
  meta = with pkgs.stdenv.lib; {
    maintainers = [ iElectric eelco chaoflow rob wkennington ];
  };
------------- blivet.nix -------------
  meta = with pkgs.stdenv.lib; {
    maintainers = [ aszlig ];
  };

</pre>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8163
base-commit: 59cc99990e9486eb97c3bd785bc4b21ac69fc30c
