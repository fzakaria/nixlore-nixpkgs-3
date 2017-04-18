From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Tue, 18 Apr 2017 21:06:16 +0000
Message-ID: <24944.c294982672@nixpkgs.nixlore.dev>
In-Reply-To: <24944@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#issuecomment-294982672
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, it looks like nox-review chokes on this PR, because it tries to pull in `lispPackages.hu.dwim.asdf`, which doesn't exist (the correct attribute is `lispPackages."hu.dwim.asdf"`).

The fundamental problem seems to be that nix-env doesn't properly quote that attribute when dumping it with `-qa`.
