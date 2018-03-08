From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03 Zero Hydra Failures (generic + x86_64-linux)
Date: Thu, 08 Mar 2018 19:28:35 +0000
Message-ID: <36453.c371596647@nixpkgs.nixlore.dev>
In-Reply-To: <36453@nixpkgs.nixlore.dev>
References: <36453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36453#issuecomment-371596647
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji This is an impurity in the build, it's depending on `/bin/sh`. Probably the fix is `patchShebangs` during `postPatch`
