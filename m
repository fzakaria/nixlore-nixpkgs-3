From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build bazel on non-NixOS
Date: Tue, 13 Aug 2019 19:56:18 +0000
Message-ID: <66311.c520984696@nixpkgs.nixlore.dev>
In-Reply-To: <66311@nixpkgs.nixlore.dev>
References: <66311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66311#issuecomment-520984696
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexvorobiev You can patch bazel to always return "nobody":
https://github.com/bazelbuild/bazel/blob/d1b344a826e02a8bc38033a6ff2e02a5d359625f/src/main/cpp/blaze_util_posix.cc#L704-L715
