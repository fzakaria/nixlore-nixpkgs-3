From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd,dtools,dub: 2.079.0 -> 2.079.1 and wrap ldc2 binary with $CC
Date: Wed, 09 May 2018 15:20:51 +0000
Message-ID: <40228.c387775835@nixpkgs.nixlore.dev>
In-Reply-To: <40228@nixpkgs.nixlore.dev>
References: <40228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40228#issuecomment-387775835
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why this is WIP is that the resulting compiler (dmd) is not working properly.
The build of dmd is successful but it can't even build a simple hello world program anymore.
The compilation results in various linker errors.
This problem was hidden because dmd wasn't building anymore for some time now.
The merge commit which introduced the problem into master was ee6894ca1297afe0caf2f389c1f9a9220826b749.
I don't know the exact problem commit but I suspect that it is 273e58ebd9f8ef04948a89d496c7cb23dab8cbe8 which made glibc 2.27 the default.
This problem only occurs on master, on 18.03 there should be no problem. At least not the last time I checked.

The error output of the hello world compilation can be seen at https://forum.dlang.org/post/ooxytxcurfzakjpqhvkt@forum.dlang.org

@shlevy Do you have a clue what might be wrong? I am having a hard time here.

To compile the hello world program with dmd just run 'dmd hello.d'
The contents of hello.d looks like this:

```
import std.stdio;

void main()
{
	writeln("test");
}
```
