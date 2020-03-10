From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Tue, 10 Mar 2020 14:16:07 +0000
Message-ID: <75584.c597109537@nixpkgs.nixlore.dev>
In-Reply-To: <75584@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#issuecomment-597109537
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll take a look at implementing this.

It might make sense to have multiple types if the differences are too big, too avoid elisp-style kitchen sink functions. e.g. toINI can’t be made much more configurable without losing any sense of structure (it already assumes very little, that headers are `[` and `]` and that you need some way of escaping header contents and rendering key-value pairs).
