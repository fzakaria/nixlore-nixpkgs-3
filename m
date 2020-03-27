From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compiling Cuda >=9.2 fails, because of hardening flags
Date: Fri, 27 Mar 2020 21:50:43 +0000
Message-ID: <83348.c605330002@nixpkgs.nixlore.dev>
In-Reply-To: <83348@nixpkgs.nixlore.dev>
References: <83348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83348#issuecomment-605330002
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For disabling fortify when using `-x cuda` I tried this [change](https://github.com/DieGoldeneEnte/nixpkgs/commit/dffa56d50ecb174f0df394832e2d68f1d6272f22). It allows to disable flags inside the wrapper at runtime and might be useful if the decision can be made purely on arguments.

For me the biggest problem was finding the problem, because I didn't expect the hardening. Using `hardeningDisable` is the best approach for my project, since it allows me to make it cuda version specific.

If you have a better idea on how to achieve this without manual user action, I would be glad to try it :)
