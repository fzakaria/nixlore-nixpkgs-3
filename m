From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccl and sbcl updated, tested on nixos x86_64
Date: Mon, 04 Dec 2017 22:07:53 +0000
Message-ID: <32240.c349122639@nixpkgs.nixlore.dev>
In-Reply-To: <32240@nixpkgs.nixlore.dev>
References: <32240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32240#issuecomment-349122639
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg you can add x86_64-darwin and i686-darwin to options in a
similar way as x86_64-linux and i686-linux are set up, e.g.:

    x86_64-darwin = {
      arch = "darwinx86";
      sha256 = "0f8rcklw6279p88zmk60d3s48f31qs0zfhfi62pjjbjaicyymnss";
      runtime = "dx86cl64";
      kernel = "darwinx8664";
    };
    i686-darwin = {
      arch = x86_64-darwin.arch;
      sha256 = x86_64-darwin.sha256;
      runtime = "dx86cl";
      kernel = "darwinx8632";
    };

arch, sha256 and runtime should be correct, don't know about kernel.

I have no way to test this, so I will not add darwin support to ccl.
