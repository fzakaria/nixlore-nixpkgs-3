From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnijfilter-common: add generic build method for Canon printer drivers (help needed)
Date: Wed, 06 May 2020 15:56:29 +0000
Message-ID: <87083.c624734531@nixpkgs.nixlore.dev>
In-Reply-To: <87083@nixpkgs.nixlore.dev>
References: <87083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87083#issuecomment-624734531
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually do it like this:

From the nixpkgs directory:
```
nix-shell default.nix --pure -A pkgs.cnijfilter-common
mkdir /tmp/canon-build
cd /tmp/canon-build
unpackPhase
cd cnijfilter-source-3.80-1
patchPhase
eval "$configurePhase"
eval "$buildPhase"
```
