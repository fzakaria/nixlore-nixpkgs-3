From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.splitString throws "stack overflow (possible infinite recursion)" on big strings
Date: Tue, 17 Sep 2019 15:52:31 +0000
Message-ID: <68951.c532283175@nixpkgs.nixlore.dev>
In-Reply-To: <68951@nixpkgs.nixlore.dev>
References: <68951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68951#issuecomment-532283175
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that looks much better indeed thank you, I usually look up for the builtins at top of lib/strings.nix 
`  inherit (builtins) stringLength substring head tail isString replaceStrings;`
and couldn't find a `split`. Not qsure what to do with the issue, I still find the error annoying. Maybe splitString could now rely on split since it seems like a not so recent addition https://github.com/NixOS/nix/pull/1516
