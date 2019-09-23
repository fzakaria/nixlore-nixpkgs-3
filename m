From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap Qt applications
Date: Mon, 23 Sep 2019 10:45:08 +0000
Message-ID: <54525.c534047455@nixpkgs.nixlore.dev>
In-Reply-To: <54525@nixpkgs.nixlore.dev>
References: <54525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54525#issuecomment-534047455
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be honest the `wrapQtApp` approach (generally turning most build-time dependencies into runtime dependencies) seems fundamentally wrong to me.

The wrapper hook is designed only to pick up host dependencies, so I really don't understand why `nativeBuildInputs` are being captured.

As far as Qt is concerned, the correct solution is to comply with FHS so that resources have well-known canonical names, but that's not an option here.

> Possibly better approach: only add those packages to `XDG_DATA_DIRS` that are already in the runtime closure.

I think it is unlikely that this would work because the Qt/KDE folks strongly prefer dynamic dependencies, but for the sake of argument, how can we detect during the build what packages are in the runtime closure?
