From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 1.2.1 -> 2.0.0
Date: Sat, 18 Jan 2020 13:21:07 +0000
Message-ID: <76851.c575897959@nixpkgs.nixlore.dev>
In-Reply-To: <76851@nixpkgs.nixlore.dev>
References: <76851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76851#issuecomment-575897959
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the `tensorflowWithCuda` build in the master branch. `tensorflowWithCuda` is not built by default by hydra, because it has a non-free nvidia dependency. 

I would also expect to keep both versions of the package. We are talking about the build system here, not some random leaf package where major version update is most probably fine.
