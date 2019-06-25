From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [WIP] tensorflow: re-enable build from source
Date: Tue, 25 Jun 2019 14:31:19 +0000
Message-ID: <63616.c505471725@nixpkgs.nixlore.dev>
In-Reply-To: <63616@nixpkgs.nixlore.dev>
References: <63616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63616#issuecomment-505471725
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is to fix the issue I explained [here](https://github.com/NixOS/nixpkgs/issues/38471#issuecomment-505189722), where `bazel` tries to take the default locations for certain tools from `PATH` during build time.

Unfortunately that still doesn't fix the underlying problem, which is the build (only with cuda for some reason) failing because bazel tries to execute `/usr/bin/ar`. More details here: https://github.com/bazelbuild/bazel/issues/8715
