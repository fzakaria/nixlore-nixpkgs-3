From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Thu, 30 Aug 2018 21:14:29 +0000
Message-ID: <45727.c417469382@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-417469382
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Disabling something conditionally on a subset of platforms is something to be done as a last resort

Agreed.

> If I find with `config.allowWhatever = true` that building package foo fails because a dependency libbar also doesn't compile on my platform, it tells me that the first thing I need to do is to fix libbar on my platform. And only if that fails, I can consider investigating whether libbar is optional, or alternatively give up and conclude that foo doesn't work on my platform. 

I don't think the facts you describe are that different from the current situation. To take your Cocoa UI x11 example, a package that so far only is expected to work on Linux might well make a bunch of such things unconditional. If this is an end application, rather than library, it's probably fairly likely, I think it's only practical to always consider the possibility that the dependency may not be needed. And this risk of "overly needed dependencies" is always there, whether one uses `meta.available` with  `config.allowWhatever = true`, or manual conditions or @matthewbauer's thing without: it's just simpler to right mandatory than conditional/optional dependencies.
