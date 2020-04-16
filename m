From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Thu, 16 Apr 2020 20:23:22 +0000
Message-ID: <85103.c614875307@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#issuecomment-614875307
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand what you mean. I think the conclusion is basically that we should not use environment variables to glue things together when possible. Environment variables are inherited, and we don't control this inheritance. That creates unwanted effects when calling subprocesses that should not inherit them (i.e. python2 package calls python3 package).

Incompatibilities could happen at any point, and trying to invent a versioning scheme for this seems like a bad idea. As @FRidh pointed out, we really only want to use two python libraries together if they belong to the exact same python interpreter. This *could* be achieved by including the full python interpreter derivation name (with the hash) in the environment variable, but that seems more hacky than the current solution.
