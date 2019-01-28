From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.moderngl: init at 5.5.0
Date: Mon, 28 Jan 2019 14:01:40 +0000
Message-ID: <54737.c458142789@nixpkgs.nixlore.dev>
In-Reply-To: <54737@nixpkgs.nixlore.dev>
References: <54737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54737#issuecomment-458142789
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing!

Good catch about the missing tests, hadn't noticed that. The PyPi tarball/zip apparently doesn't contain any tests. Digging a bit deeper I found this closed merge request: https://github.com/NixOS/nixpkgs/pull/40767  I tried that route (fetching sources from github and explicitly running pytest) but that gave me the same error as @PsyanticY ```mgl.Error: cannot detect the display```

I'm not 100% sure, but I think the library can't run without a X display. Seems logical since the library probably tries to run some OpenGL commands on the GPU. My conclusion is that this library is not testable in the nix build environment. Does that reasoning make sense? Is it okay to skip tests for this reason?

I have tested the library by running the examples from the ModernGL github.
