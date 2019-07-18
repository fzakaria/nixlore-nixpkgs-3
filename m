From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: derivation includes a config file that is ignored and produces warning
Date: Thu, 18 Jul 2019 08:20:39 +0000
Message-ID: <65011.c512715981@nixpkgs.nixlore.dev>
In-Reply-To: <65011@nixpkgs.nixlore.dev>
References: <65011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65011#issuecomment-512715981
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised.

I don't have this warning on linux and removing the config file leads to a regression of #63096 during `bazel` nixpkgs build time. I don't see this warning either on rules_haskell darwin CI.

This is the detection mecanism on bazel:

https://github.com/bazelbuild/bazel/blob/master/src/main/cpp/option_processor.cc#L421-L435

And this is the called utility function:

https://github.com/bazelbuild/bazel/blob/master/src/main/cpp/option_processor.cc#L182-L208

I'm having issues wrapping my head around the code.
