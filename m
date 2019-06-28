From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix the compilation of .proto on Darwin
Date: Fri, 28 Jun 2019 03:05:17 +0000
Message-ID: <63879.c506582669@nixpkgs.nixlore.dev>
In-Reply-To: <63879@nixpkgs.nixlore.dev>
References: <63879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63879#issuecomment-506582669
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guibou @Profpatsch as you can see in the ofborg result, this works well on Linux but breaks on Darwin. This test replicates the environment that I run Bazel in my proprietary project.

I can't see the full error here as it gets snipped, but on my project, I can see this (snipped unrelated args):

```
external/local_config_cc/cc_wrapper.sh -o bazel-out/host/bin/external/com_google_protobuf/protoc [ ..snip.. ] -lpthread -lm -Wl,-S -undefined dynamic_lookup -headerpad_max_install_names -lstdc++ -lm ''
```

The issue is happening at the very last argument `-lm ''`. I remove the empty string denoted by `''`, I'm able to compile correctly. Why is it getting an empty string still?

I'd love to figure out how to fix this and include this test in nixpkgs to help us determine the C/C++ environment for NixOS/Darwin.
