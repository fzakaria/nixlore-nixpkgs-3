From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: Allow paths as submodule values
Date: Tue, 07 Jan 2020 15:47:34 +0000
Message-ID: <76861.c571643864@nixpkgs.nixlore.dev>
In-Reply-To: <76861@nixpkgs.nixlore.dev>
References: <76861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76861#issuecomment-571643864
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we could switch all `either submodule path` to `either path submodule`, a problem is that `either submodule path` won't work with future versions of nixpkgs, and `either path submodule` won't work with past versions of nixpkgs. This means projects defining such a type can't accommodate all different nixpkgs versions if they use such a type.
