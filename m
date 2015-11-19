From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add a wrapper to gdb which adds gcc (or other paths) as safe path
Date: Thu, 19 Nov 2015 12:55:04 +0000
Message-ID: <11139.c158048961@nixpkgs.nixlore.dev>
In-Reply-To: <11139@nixpkgs.nixlore.dev>
References: <11139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11139#issuecomment-158048961
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you're right, I thought the propagatedBuildInput would magically do the trick when in fact we need propagatedUserEnvPkgs and then you also have to run the default builder...
Anyway, now it seems to work. Alternatively, we could also create a symlink tree with buildEnv
