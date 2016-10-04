From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Optionalize more kernel features
Date: Tue, 04 Oct 2016 19:17:36 +0000
Message-ID: <19194.c251485431@nixpkgs.nixlore.dev>
In-Reply-To: <19194@nixpkgs.nixlore.dev>
References: <19194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19194#issuecomment-251485431
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a), I think it is still a good idea to make it impossible to disable any options that are required for NixOS (there's way too many kernel options for me at least to know what they all do or if they're required). It does seem like many options are recommendations instead of requirements though, so maybe default to being optional, and have something to mark (maybe the suffix `!`) required options (which are the only ones checked)?

I don't know which options are actually required though, so I couldn't implement that.

For b), I think it's already possible to use  the `configfile` option with `buildLinux` directly if you want full control of the generated config, so I don't think another option to disable checks is useful.

Alternately I saw @cstrahan assigned himself to #12158, so maybe that will happen sooner rather than later.
