From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Fix running with --use-gl=egl.
Date: Wed, 14 Aug 2019 16:56:10 +0000
Message-ID: <64809.c521329262@nixpkgs.nixlore.dev>
In-Reply-To: <64809@nixpkgs.nixlore.dev>
References: <64809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64809#issuecomment-521329262
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We ran into this trying to get Chromium headless to work with WebGL. The workaround we used was just to set ```LD_LIBRARY_PATH=${libGL}/lib:$LD_LIBRARY_PATH```, but this is a much better solution.
