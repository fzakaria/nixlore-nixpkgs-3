From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc 7.8.3 from nixpkgs emits readlink and compiler warnings on OS X 10.9.4
Date: Sat, 08 Nov 2014 00:15:13 +0000
Message-ID: <3641.c62234531@nixpkgs.nixlore.dev>
In-Reply-To: <3641@nixpkgs.nixlore.dev>
References: <3641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3641#issuecomment-62234531
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc-wrapper has the path to GNU coreutils hard-coded into its expression, i.e. it's unlikely that this warning is generated in the wrapper script.

If you run `cat $(type -p ghc)`, you should see the complete path to the "real" ghc binary. What happens when you call that one directly to compile the test file? Does the readlink warning  still occur?
