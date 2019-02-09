From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 09 Feb 2019 09:44:08 +0000
Message-ID: <54306.c462029921@nixpkgs.nixlore.dev>
In-Reply-To: <54306@nixpkgs.nixlore.dev>
References: <54306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54306#issuecomment-462029921
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I must say I'm still not really convinced about the advantages of _not_ propagating the `pkg-config` command from `python*Packages.pkgconfig`, but I'm keeping that as it is.

The advantage is that people only use the Python package when it's really needed. It's also a general scheme people should learn. E.g. pythonPackages.graphviz had the same problem: https://github.com/NixOS/nixpkgs/pull/52523. There, it makes even more sense not to propagate since the package is also used at runtime.
