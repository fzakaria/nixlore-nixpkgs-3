From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for setupPyDistFlags
Date: Sat, 13 Jul 2019 11:30:39 +0000
Message-ID: <64682.c511114717@nixpkgs.nixlore.dev>
In-Reply-To: <64682@nixpkgs.nixlore.dev>
References: <64682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64682#issuecomment-511114717
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aske Given that you de facto used this as global options and I need it too for Tensorflow we could add `setupPyGlobalFlags` which is basically a renamed version of your previous argument. For pyproject we would need to:

1. Use `--global-option` for `setupPyGlobalFlags` (so just use it in current `options`);
2. Add `buildOptions` with `--build-option` for `setupPyBuildFlags` (move it from `options`).
