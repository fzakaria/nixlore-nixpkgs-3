From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relax code style checks in python testing driver's testScripts's
Date: Thu, 27 Aug 2020 05:21:53 +0000
Message-ID: <72964.c681523519@nixpkgs.nixlore.dev>
In-Reply-To: <72964@nixpkgs.nixlore.dev>
References: <72964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-681523519
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are a few more examples of tests that are going to fail randomly when ported to Python:

  * https://github.com/headcounter/deployment/blob/c74d9b63a4aa7c0c91b6f0aca1c72b6db3e91b1b/tests/headcounter/per-vhost/xmppoke.nix#L94-L95
  * https://github.com/headcounter/deployment/blob/c74d9b63a4aa7c0c91b6f0aca1c72b6db3e91b1b/tests/nsd-zone-writer.nix#L56
  * https://github.com/aszlig/avonc/blob/9c9a3fc0b3ae6277f9f1ca69bcc1566f2aac2e0a/tests/upgrade.nix#L147
  * https://github.com/headcounter/shabitica/blob/b5bd254a30b54ec06a363e76273b01d849383809/tests/migrations/default.nix#L110
  * https://github.com/headcounter/shabitica/blob/b5bd254a30b54ec06a363e76273b01d849383809/tests/imageproxy.nix#L148
  * https://github.com/headcounter/shabitica/blob/b5bd254a30b54ec06a363e76273b01d849383809/tests/backup.nix#L60
  * https://github.com/openlab-aux/vuizvui/blob/ba4d305738ea9fef5d9ca87571938f71382062ff/tests/games/starbound.nix#L79

The reason for this is that they're parametrized (eg. via the FQDN or subtest description) and `black` doesn't know about Nix string antiquotations.

Furthermore, I think using `black` on inline code also makes the code less readable, because it tends to fill more vertical space (eg. see the Chromium test [before](https://github.com/NixOS/nixpkgs/blob/c95612a5a2d4bd93011c042066c6c3deacfd436d/nixos/tests/chromium.nix#L45) and [after](https://github.com/NixOS/nixpkgs/blob/c5f5462eb4d7d7e8f8804df34705843f45176b74/nixos/tests/chromium.nix#L47) the conversion).

**edit:** One workaround would be to start every `testScript` with `# fmt: off` by default, so if we just document this accordingly that would be ugly but still work.
