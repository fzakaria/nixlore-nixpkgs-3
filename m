From: "mfarrugi" <mfarrugi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make Bazel building the Bazel java-tutorial out of the box
Date: Thu, 24 Sep 2020 03:37:25 +0000
Message-ID: <86410.c698091586@nixpkgs.nixlore.dev>
In-Reply-To: <86410@nixpkgs.nixlore.dev>
References: <86410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86410#issuecomment-698091586
X-GitHub-Login: mfarrugi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch 

https://github.com/bazelbuild/examples/tree/master/java-tutorial
https://github.com/bazelbuild/examples/blob/master/java-tutorial/WORKSPACE

Bazel fetches `@remotejdk11_linux` by default and should fail on attempting to fetch instead of at runtime. The fetch failed for me when I tried to run some cc tests w/o networking, and led to #98611 .
