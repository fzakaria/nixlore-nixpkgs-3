From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate propagatedUserEnvPkgs
Date: Wed, 11 Jul 2018 16:52:37 +0000
Message-ID: <43049.c404238696@nixpkgs.nixlore.dev>
In-Reply-To: <43049@nixpkgs.nixlore.dev>
References: <43049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43049#issuecomment-404238696
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience, `propagatedUserEnvPkgs` can almost always be wrapping (optionally with [trivial patch](https://github.com/NixOS/nixpkgs/blob/b4d9f481f526382e4808e1a83255cc7bbebc52a1/pkgs/development/libraries/dleyna-core/0001-Search-connectors-in-DLEYNA_CONNECTOR_PATH.patch)). What is much worse are dependencies on systemd services (e.g. https://github.com/NixOS/nixpkgs/issues/42873#issuecomment-404226924).
