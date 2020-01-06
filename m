From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldc-1.17.0 fails to build
Date: Mon, 06 Jan 2020 13:39:33 +0000
Message-ID: <76973.c571141612@nixpkgs.nixlore.dev>
In-Reply-To: <76973@nixpkgs.nixlore.dev>
References: <76973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76973#issuecomment-571141612
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, looks like a012d5eebba466d778945573295b22b2a0a1f3fd is commit introducing the failure. The `cmakeFlags` relied on shell expansion which no longer happens, so we get this: 
```
 -DD_FLAGS=-d-version=TZDatabaseDir;-d-version=LibcurlPath;-J$PWD
```
Instead of this:
```
-DD_FLAGS=-d-version=TZDatabaseDir;-d-version=LibcurlPath;-J/build/ldc-1.17.0-src
```
