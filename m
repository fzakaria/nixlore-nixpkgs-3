From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add nixpkgs.pkgs option
Date: Fri, 12 Jan 2018 14:23:15 +0000
Message-ID: <33700.c357250830@nixpkgs.nixlore.dev>
In-Reply-To: <33700@nixpkgs.nixlore.dev>
References: <33700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33700#issuecomment-357250830
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a very good idea, but does not address the general usefulness of being able to inject `pkgs` directly. If I already have a `pkgs` that I need to use, I don't want to jump through any hoops to use it for a NixOS.
Also, `pkgs` provides an 'escape hatch' for modifications to NixPkgs that can not be achieved through the current `nixpkgs.*` options.

That's the point of PR https://github.com/NixOS/nixpkgs/pull/32422 in which @nbp suggested `externalPkgs`. That's what I've implemented here as `pkgs`, keeping the name simple.
