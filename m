From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update mongodb-tools
Date: Sun, 09 Oct 2016 18:05:58 +0000
Message-ID: <19395.c252502028@nixpkgs.nixlore.dev>
In-Reply-To: <19395@nixpkgs.nixlore.dev>
References: <19395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19395#issuecomment-252502028
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I tried this:

```
git clone git@github.com:mongodb/mongo-tools.git
cd mongo-tools
nix-shell -p go2nix go
source ./set_gopath.sh
./build.sh
go2nix save
# => Current dir mongo-tools is outside of GOPATH(...). Can't get current package name
```
