From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromGitHub: add goPackagePath similar to meta.homepage
Date: Fri, 18 Jan 2019 03:52:19 +0000
Message-ID: <49595.c455419078@nixpkgs.nixlore.dev>
In-Reply-To: <49595@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595#issuecomment-455419078
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to me like an inappropriate addition to `fetchFromGitHub`. Some casual (rip)grepping suggests nearly 10k uses, so the convenience added to around 300 packages seems hardly worth adding cruft to many more. With that said, it's not a big deal to just ignore `goPackagePath` in the remaining 9700-ish packages.

Could we instead update `buildGoPackage` to choose a sensible default (à la `nakedUrl`) for `goPackagePath`, allowing overrides when necessary, e.g. the ["few packages" above](https://github.com/NixOS/nixpkgs/pull/49595#issuecomment-435090184)?
