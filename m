From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #7272 - re-Add modulesPath and add error context on module arguments evaluation.
Date: Sun, 31 May 2015 18:15:28 +0000
Message-ID: <7835.c107231408@nixpkgs.nixlore.dev>
In-Reply-To: <7835@nixpkgs.nixlore.dev>
References: <7835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7835#issuecomment-107231408
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we did not had any issue for introspecting whatever or not an attribute has a default value (see https://github.com/NixOS/nixpkgs/pull/7835#issuecomment-103142770), then we would have had 2 other solutions:

1/ Use `tryEval`, and use a trial and error on the evaluation of the `imports` to determine which set of arguments are required for the evaluation of the imports. Which means that we could have a combinatorial complexity on the resolution of the minimal set of arguments which are required by `imports`.

2/ Have to different values for the module arguments, depending if we are evaluating the `imports`, or if we are evaluating the modules.  If we are evaluating the `imports`, then we would be replace any access to `_module.args` by an assertion, and use the `evalModules` `extraArgs` by default.  If we are evaluating the module, then we would resolve `_module.args` and use the `evalModules` `extraArgs` as forced value of the `_module.args`.
