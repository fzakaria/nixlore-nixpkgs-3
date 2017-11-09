From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: 1.7 -> 1.8
Date: Thu, 09 Nov 2017 17:20:58 +0000
Message-ID: <31392.c343227107@nixpkgs.nixlore.dev>
In-Reply-To: <31392@nixpkgs.nixlore.dev>
References: <31392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31392#issuecomment-343227107
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What other way do you see to resolve #31236 other than adding `autoreconfHook` to all packages?

If we were to use autoreconf for all autotools based projects by default, we should detect and run it in `stdenv/generic/setup.sh`, because otherwise it becomes an ugly and laborious style requirement. Suppose a PR with a new project comes, it builds and runs, it is perfect according to the current conventions, but it is built with autotools and has no autoreconfHook. Do we ask to add it? How do we justify this? So far while reviewing a PR I do not have to care if the project is built with autotools or with a manually written Makefile, should I pay attention to that?
