From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sun, 24 Feb 2019 15:09:54 +0000
Message-ID: <56227.c466785205@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-466785205
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you were to apply the same logic to the rest of NixOS then you can argue that `mkOption` needs to shed half of its arguments. Say `apply`, for instance. Why have `apply` when you can define another option and `apply` from one to the other in `config` part of some NixOS module somewhere? Why have `default` when you can have `mkDefault` in `config`? Why have `internal` when you can filter them out in manual's generator?

- `apply` is needed because it's the only way to apply a function to the merged option result, but before it becomes the final value. This becomes useful when you need to change values of an option depending on the options value itself, which otherwise wouldn't be possible.
- `default` is needed because users of modules want to set a default comfortably and bundled with the definition, and we don't want everybody to have to write such a data transformation thing, that would be annoying.

    Why is it not acceptable in this PR? Because it's only used in a single place. Between choosing a more bloated `mkOption` implementation with some ugly workaround to make it work, and just some data transformations for where you actually need that functionality, I'd choose the latter any day.
- `internal` is needed because similarly with `default`, we want to keep this bundled with the definition because that makes sense and is easy to use.

The module system and the splicing business is complicated enough already, I'd rather avoid making it even worse. And I'm pretty sure what I'm suggesting isn't as bad as you make it out to be, I'll give it a go myself to see how it will work.
