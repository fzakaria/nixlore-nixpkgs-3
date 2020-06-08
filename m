From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.vimPlugins.youcompleteme fails to start server
Date: Mon, 08 Jun 2020 03:49:52 +0000
Message-ID: <83977.c640348328@nixpkgs.nixlore.dev>
In-Reply-To: <83977@nixpkgs.nixlore.dev>
References: <83977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83977#issuecomment-640348328
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the issue is the library is not added to the `PYTHONPATH` because ycmd is built with the generic `mkDerivation` rather than `buildPythonPackage`.
