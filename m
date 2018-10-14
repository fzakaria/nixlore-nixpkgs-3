From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generators: make toPretty handle floats correctly
Date: Sun, 14 Oct 2018 12:49:23 +0000
Message-ID: <48328.c429623837@nixpkgs.nixlore.dev>
In-Reply-To: <48328@nixpkgs.nixlore.dev>
References: <48328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48328#issuecomment-429623837
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, anyway when you `toPretty` a string with `"` in it it returns a value that doesn't parse as nix code

Ah, right. `toPretty` should be okay, but the rest of generators shouldn’t provide builtin support for floats until they don’t lose information (what use is a datatype for a configuration language that can’t be correctly transformed into a string after all).
