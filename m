From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use XQuartz on Darwin
Date: Tue, 22 Jul 2014 07:48:37 +0000
Message-ID: <3101.c49708348@nixpkgs.nixlore.dev>
In-Reply-To: <3101@nixpkgs.nixlore.dev>
References: <3101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3101#issuecomment-49708348
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks well-separated, and quite a lot of work, too.

I know very little about darwin and less about XQuartz, but what is the purpose of mesa there? It is (transitively) used by many other packages, as they need libGL_. At build time it's probably fine to use the newly added mesa-darwin, but during runtime I would expect to prefer the native /usr/lib/libGL_ on the machine, just as on NixOS we use the one from the chosen GPU driver.
