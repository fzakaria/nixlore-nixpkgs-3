From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add writeOnly options to the module system
Date: Sat, 10 Nov 2018 12:13:24 +0000
Message-ID: <49766.c437579725@nixpkgs.nixlore.dev>
In-Reply-To: <49766@nixpkgs.nixlore.dev>
References: <49766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49766#issuecomment-437579725
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, you want to make uses of an option obsolete, and still be able to read its content for the time being?

Any reason not to use `mkRenamedOptionModule`, to produce the writeOnly error message on `use`, while reading the definitions from another `internal` option based on `mkAliasDefinitions`?

Adding extra attributes to `evalOptionValue` should be unnecessary nowadays, and would only increase the memory used by NixOS.
