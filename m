From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need to generate a 'dir' file for Texinfo manuals
Date: Sat, 21 Jun 2014 09:57:46 +0000
Message-ID: <3030.c46749398@nixpkgs.nixlore.dev>
In-Reply-To: <3030@nixpkgs.nixlore.dev>
References: <3030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3030#issuecomment-46749398
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run this code in my `~/.bash_login` file to (re-)generate a `dir` file for my user's environment:

```
shopt -s nullglob

dir="$HOME/.cache/info"
mkdir -p "$dir"

now=$(date "+%s")
if [ -f "$dir/dir" ]; then
  mtime=$(stat --format="%Y" .cache/info/dir)
else
  mtime=0
fi
let age="$now - $mtime"
if [ $age -lt 21600 ]; then
  exit 0
fi

for i in $(IFS=:; echo $INFOPATH); do
  for j in "$i/"*; do
    if [[ "$j" =~ (-[0-9]+|/dir)$ ]]; then
      : ignore this file
    else
      install-info --quiet "$j" "$dir/dir"
    fi
  done
done
```
