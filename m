From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Vulkan packages
Date: Fri, 22 Feb 2019 16:48:06 +0000
Message-ID: <55959.c466463999@nixpkgs.nixlore.dev>
In-Reply-To: <55959@nixpkgs.nixlore.dev>
References: <55959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55959#issuecomment-466463999
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> glslang is handled a bit oddly because it has three different sources, all of which must be overridden simultaneously by e.g. vulkan-validation-layers. I'd prefer to do this in a way that uses the `overrideAttrs` pattern and doesn't force callers to invoke `callPackage` and thereby complicate overriding dependencies, but it's not clear to me how to do that.

I'd do it like this:

```
glslang.override {
  spirv-tools = …;
}.overrideAttrs ({ ... }: {
  version = …;
  src = fetchFromGitHub { … };
})
```
