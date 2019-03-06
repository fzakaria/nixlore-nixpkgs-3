From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium (72): Add hardware video decoding using VAAPI
Date: Wed, 06 Mar 2019 18:36:12 +0000
Message-ID: <56973.c470223366@nixpkgs.nixlore.dev>
In-Reply-To: <56973@nixpkgs.nixlore.dev>
References: <56973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56973#issuecomment-470223366
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This supersedes #56794 where I messed up the git history.
Here the different commits of the aforementioned PR are merged into one and a fix was added to expose libva in dlopen search path, using the method provided by @colemickens.

I can confirm that videos are indeed decoded through libva, both with the i965 and iHD. Checked in chromium logs, chrome://media-internals and gpu-top.

Instead of explicitly setting LD_LIBRARY_PATH to expose the lib, I'd much prefer using the ''runtimeDependencies'' mechanism that modifies the binary rpath. I guess some post-build hooks should be set up. I'll look into it.

@colemickens @hyperfekt @yorickvP
