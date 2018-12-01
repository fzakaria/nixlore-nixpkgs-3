From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit-tmpdir hook: use abspath matching on RPATH entries
Date: Sat, 01 Dec 2018 22:35:25 +0000
Message-ID: <51317.c443463997@nixpkgs.nixlore.dev>
In-Reply-To: <51317@nixpkgs.nixlore.dev>
References: <51317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51317#issuecomment-443463997
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is one possibility:
```
$  { sed "s/^/:/" | grep -F ":/build" ; }<<EOF 
/build:/build/:/build/bar:/buildbar:/foo/build
/foo/build:/build
/build:/foo
/foo/build
EOF  
:/build:/build/:/build/bar:/buildbar:/foo/build
:/foo/build:/build
:/build:/foo
```
that is
```
patchelf --print-rpath "$i" | sed 's/^/:/' | grep -q -F ":$TMPDIR/";
