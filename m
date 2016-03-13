From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the tool "nixos-typecheck" that can check an option declaration to:
Date: Sun, 13 Mar 2016 18:00:25 +0000
Message-ID: <13607.c196013057@nixpkgs.nixlore.dev>
In-Reply-To: <13607@nixpkgs.nixlore.dev>
References: <13607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13607#issuecomment-196013057
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ts468 ,

The suggested change is highly intrusive.  I can understand the will of adding the `typerep` attribute, such that we can better way of handling time in a computer friendly manner.  If you want to make another pull-request with the `typerep` attribute, that would be fine.

But I do not understand what is this type inference story or how it influence in plays in the module evaluation.

All values, definitions, declarations are available for introspection without the need to make such invasive changes.  This is how `nixos-option` is made, as an external tool.  If we are looking at a sanitizer / linter tool, I do not see why we would need such instrumentation.
