From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.12.0 -> 0.13.0
Date: Mon, 14 May 2018 05:49:31 +0000
Message-ID: <40424.c388703957@nixpkgs.nixlore.dev>
In-Reply-To: <40424@nixpkgs.nixlore.dev>
References: <40424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40424#issuecomment-388703957
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work when building `0.13.0` on NixOS, and I haven't looked into why and how to fix it because I needed a non-`customBash` approach anyway to make it work on darwin: Bazel uses `sandbox-exec` to execute actions on darwin, which disallows non-binaries used as interpreters in shebangs.
