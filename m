From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atom: broken dependencies with nixpkgs-master
Date: Thu, 14 Apr 2016 12:48:59 +0000
Message-ID: <14660.c209923666@nixpkgs.nixlore.dev>
In-Reply-To: <14660@nixpkgs.nixlore.dev>
References: <14660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14660#issuecomment-209923666
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Post-multiple-outputs `buildEnv` by default links binary outputs, not library ones. That is, if you have package `foo` split into `foo.bin` and `foo.lib` (all libraries residing in latter), `buildEnv` wouldn't link `.lib` by default. This could have been fixed by adding `extraOutputsToInstall` argument for `buildEnv` but I instead removed `buildEnv` and used `makeLibraryPath` function (which does the right thing without another derivation).
