From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to fix substitute stdenv command in setup.sh?
Date: Fri, 07 Apr 2017 16:11:42 +0000
Message-ID: <24372.c292580025@nixpkgs.nixlore.dev>
In-Reply-To: <24372@nixpkgs.nixlore.dev>
References: <24372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24372#issuecomment-292580025
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sed` solution could be improved using some control character: `sed "$(echo -e "s\x01foo\x01bar\x01")"`. This still won't work with newlines however.

I'm not good at reading awk; @dezgeg, does it have problems of that kind (i.e. will it work with newlines, special characters etc.)?
