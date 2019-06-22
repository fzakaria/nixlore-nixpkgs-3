From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting src = ../../.; sourceRoot = "subproject" results in file system permission errors
Date: Sat, 22 Jun 2019 14:49:08 +0000
Message-ID: <15495.c504671849@nixpkgs.nixlore.dev>
In-Reply-To: <15495@nixpkgs.nixlore.dev>
References: <15495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15495#issuecomment-504671849
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a similar issue implementing #63655, where the command-line utility, whose crate is named "sequoia-tool", is in the `/tool` inside the git repository. I've solved it by simply putting `cargoBuildFlags = [ "--package=sequoia-tool"];` in the derivation.
