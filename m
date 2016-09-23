From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A couple of vulkan utilities
Date: Fri, 23 Sep 2016 17:57:13 +0000
Message-ID: <14404.c249260406@nixpkgs.nixlore.dev>
In-Reply-To: <14404@nixpkgs.nixlore.dev>
References: <14404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404#issuecomment-249260406
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why it's failing, but it's important that we keep it or something very similar to ensure that revisions don't fall out of sync with what the package expects. What's unclear about its mode of operation? It reads the first 40 bytes from a file in the source which identifies a git hash.

I don't know that there's something wrong with it.  I'm new to nix, and I couldn't find any other packages that reference files in the source directory like that.  Any idea why it's failing CI?

> Yes, for example shaderc requires glslang.

I was just thinking about vulkan-loader.  Using `bash update_external_sources.sh` works for building the loader and validation libraries, but without the demos it might not need the dependencies at all.
