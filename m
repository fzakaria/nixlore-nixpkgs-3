From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: core packages: long interpreter lines with long nix store path prefix
Date: Sat, 07 Nov 2015 08:07:22 +0000
Message-ID: <10854.c154653176@nixpkgs.nixlore.dev>
In-Reply-To: <10854@nixpkgs.nixlore.dev>
References: <10854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10854#issuecomment-154653176
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some experimentation I got the hello to work by offering
```
/home/ts2/inst/nix
```
as the
```
./configure --prefix=/home/ts2/inst/nix
```
However, I suspect that it is not the only issue. For example, the
```
<nix installation home>/etc/profiles.d/nix.sh
```
seemed to be not working, if the Nix installation path was
```
./configure --prefix=/opt/nix
# id est outside of $HOME
```
So, may be there is a mixture of issues at play.
