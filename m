From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to "determined the impact on package closure size"
Date: Mon, 03 Dec 2018 04:33:18 +0000
Message-ID: <51368.c443586170@nixpkgs.nixlore.dev>
In-Reply-To: <51368@nixpkgs.nixlore.dev>
References: <51368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51368#issuecomment-443586170
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a script. Where is the right place for it, so Nix(OS) users can use it?

Maybe a nixpkgs package and command using `nix run`?

```
#! /usr/bin/env nix-shell
#! nix-shell -i bash -p bc

# assign variables
PATH1=$1
PATH2=$2

NAME="compare-path-size"
VERSION="0.1.0"

# declare functions
function print_usage() {
  echo -e "USAGE: $NAME PATH1 PATH2\n"
  echo "Compare closure size of 2 paths from nix store."
  exit
}

function print_version() {
  echo "$NAME version $VERSION"
  exit
}

function check_path() {
  nix path-info -S $1 &>/dev/null
  exit_code=$?
  if [ $exit_code -ne 0 ]; then
    echo "Error: can't get closure size of $1" >&2
    exit $exit_code
  fi
}

function get_path_size() {
  local OUTPUT="$(nix path-info -S $1)"
  # return part after last ' ' (size)
  echo ${OUTPUT##* }
}

# check for parameters
case "$1" in
  -h|--help)
    print_usage
    ;;
  --version)
    print_version
    ;;
esac

# check if 2 arguments passed
if ! [ $# -eq 2 ]; then
  print_usage
fi

# check if input is a valid path
check_path $PATH1
check_path $PATH2

# get path size in bytes
PATH1_SIZE=$(get_path_size $PATH1)
PATH2_SIZE=$(get_path_size $PATH2)

# calculate difference
PERCENT=$(echo "scale=2;$PATH2_SIZE * 100 / $PATH1_SIZE - 100" | bc)
MB=$(echo "scale=2;($PATH2_SIZE - $PATH1_SIZE) / 1000000" | bc)

# output difference
echo "Closure size difference is $MB MB ($PERCENT%)."
```
