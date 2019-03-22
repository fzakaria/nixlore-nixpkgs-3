From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Fri, 22 Mar 2019 03:36:35 +0000
Message-ID: <57837.c475483002@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-475483002
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas Okay, I've pushed it again, here's a screenshot of it working again. I had dropped an important line when rebasing/splitting the PR.

![2019-03-21-203320_3840x2160_scrot](https://user-images.githubusercontent.com/327028/54799059-b7515e80-4c18-11e9-8add-94fd3669f875.png)

Rebuilt against nixos-unstable again. This should get you the same build and leverage my cache:
```
set -x
set -u
set -e

# first arg is my nixpkgs branch
b=${1}
shift

export GDK_BACKEND=x11
export url="https://github.com/colemickens/nixpkgs/archive/${b}.tar.gz"
o=()
o+=("--option" "narinfo-cache-negative-ttl" "0")
o+=("--option" "binary-caches" "https://cache.nixos.org https://nixpkgs-wayland.cachix.org https://colemickens.cachix.org")
o+=("--option" "substituters" "https://cache.nixos.org https://nixpkgs-wayland.cachix.org https://colemickens.cachix.org")
o+=("--option" "trusted-public-keys" "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= nixpkgs-wayland.cachix.org-1:3lwxaILxMRkVhehr5StQprHdEo4IrE8sRho9R9HOLYA= colemickens.cachix.org-1:oIGbn9aolUT2qKqC78scPcDL6nz7Npgotu644V4aGl4=")

# second arg is the package name
p=$1
shift

# chromium
export NIX_PATH=nixpkgs=${url}
nix-shell "${o[@]}" -p "${p}"
```
and then invoke it: ```./script 4a27575 chromium``` and then ```chromium```.
