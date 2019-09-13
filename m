From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Expose pname & version in meta
Date: Fri, 13 Sep 2019 06:17:53 +0000
Message-ID: <68620.c531113162@nixpkgs.nixlore.dev>
In-Reply-To: <68620@nixpkgs.nixlore.dev>
References: <68620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68620#issuecomment-531113162
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-env` anyway will stay with Nix heuristic split (so it will split "package-unstable-20190101" as "package-unstable" and "20190101" irregardless of whether `pname` is "package", "package-unstable" or absent).

That's one of the reasons I really dislike this "unstable-" versions naming.  It confuses things, and I can see almost no advantages of that scheme.  For example, I use `nix-env -i /some/nix/store/path` and there it's not even possible to detect where version starts.
