From: "ekmecic" <ekmecic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding Clang to the buildInputs breaks G++/GCC linkage step
Date: Sun, 01 Oct 2017 14:52:15 +0000
Message-ID: <29877.c333381927@nixpkgs.nixlore.dev>
In-Reply-To: <29877@nixpkgs.nixlore.dev>
References: <29877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29877#issuecomment-333381927
X-GitHub-Login: ekmecic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per request of @orivej I'm mentioning how this issue is affecting my workflow.

I use [irony](https://github.com/Sarcasm/irony-mode) and [rtags](https://github.com/Andersbakken/rtags) for my C/C++ development. The basic principle of these tools is that they use libclang to process your source code for IDE-like functionality, i.e. autocomplete, jump-to-definition, find refs etc. To process your project, it must be compiled by clang.

The problem is that clang doesn't have a standard library in it's search path, so if your project has (as an example) `#include <iostream>` in it, it will fail to compile and the tools will fail to work as a result. I've developed a workaround for this, but it's janky and typically breaks on system updates.

The ideal situation for me is one where I can use both gcc and clang standalone from my regular command line. This was I can compile my projects with gcc and clang, but also use clang as the backend for my dev tools. Right now this is impossible without workarounds.
