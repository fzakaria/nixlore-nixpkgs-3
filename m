From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd & ldc: Fix bootstrap dmd to build with sandboxing of nixUnstable and fix dmd to build on Darwin; Disable check phases of dmd and ldc because of sandboxing problem
Date: Sat, 16 Sep 2017 13:33:19 +0000
Message-ID: <29469.c329968687@nixpkgs.nixlore.dev>
In-Reply-To: <29469@nixpkgs.nixlore.dev>
References: <29469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29469#issuecomment-329968687
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't seen that one before.
The range violation error is the problem which is terminating the build.
Do you happen to have some special network settings on that machine? Can you elaborate about your environment and how you start the build with which versions and so on.
Maybe I am able to reproduce the problem.

My wild guess is that the call to gethostbyaddr (https://github.com/dlang/phobos/blob/v2.067.1/std/socket.d#L839) is failing.
It seems the test is trying to resolve the hostname for 127.0.0.1 but fails.
What is the output of this python code:

```
import socket
socket.gethostbyaddr('127.0.0.1')
```
