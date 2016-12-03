From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common update script (do not merge, PR opened for comments)
Date: Sat, 03 Dec 2016 14:54:29 +0000
Message-ID: <20844.rc90758381@nixpkgs.nixlore.dev>
In-Reply-To: <20844.patch.f043181894bf@nixpkgs.nixlore.dev>
References: <20844@nixpkgs.nixlore.dev> <20844.patch.f043181894bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20844#discussion_r90758381
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
> @@ -165,6 +172,46 @@ stdenv.mkDerivation {
> [...]
> +                 sed s"/.$//" | \
> +                 grep "^[0-9]" | \
> +                 sort --version-sort | \
> +                 grep -v "funnelcake" | \
> +                 grep -e "${if isBeta then "b" else ""}\([[:digit:]]\|[[:digit:]][[:digit:]]\)$" | ${if isBeta then "" else "grep -v \"b\" |"} \
> +                 tail -1`
> +        shasums=`curl --silent $url$version/SHA512SUMS`
> +

```bash
cat > $tmpfile <<EOF
{
  version = "$version";
  sources = [
EOF
for arch in linux-x86_64 linux-i686; do
  for line in `echo "$shasums" | grep $arch | grep "firefox-$version.tar.bz2$" | tr " " ":"`; do
    cat >> $tmpfile <<EOF
    { url = "$url$version/$arch/`echo $line | cut -d":" -f3`";"
      locale = "`echo $line | cut -d":" -f3 | sed "s/$arch\///" | sed "s/\/.*//"`";
￼      arch = "$arch";
      sha512 = "`echo $line | cut -d":" -f1`";
    }
EOF
done
cat >> $tmpfile <<EOF
    ];
}
EOF
```
