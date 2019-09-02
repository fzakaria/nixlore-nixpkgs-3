From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia module: set LD_LIBRARY_PATH
Date: Mon, 02 Sep 2019 06:28:09 +0000
Message-ID: <67893.c527019089@nixpkgs.nixlore.dev>
In-Reply-To: <67893@nixpkgs.nixlore.dev>
References: <67893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67893#issuecomment-527019089
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we'll need to roll back on 19.09 after all. However there are at least two different issues:

* older applications not working without LD_LIBRARY_PATH;
* CUDA broken because libcuda cannot be found.

I don't know any better way to solve the second issue than leaving LD_LIBRARY_PATH enabled for Nvidia (on master too).

EDIT: github layout explodes when replying by mail and even with manual editing I cannot fix it!
