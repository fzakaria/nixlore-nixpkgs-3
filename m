From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: advise against overriding whole phases
Date: Sat, 03 Jun 2017 14:51:12 +0000
Message-ID: <26345.c305979694@nixpkgs.nixlore.dev>
In-Reply-To: <26345@nixpkgs.nixlore.dev>
References: <26345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26345#issuecomment-305979694
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the problem with Qt5 would be rather avoided by adding _qtRmTmp and _qtFixCMakePaths to $preFixupPhases rather than $postInstallHooks.

Then you have the same problem whenever someone overrides `fixupPhase`. That's less common, but it imposes the same constraint on packagers: don't override any whole phase without running the pre- and post-hooks.
