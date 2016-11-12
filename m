From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: add overrideAttrs function
Date: Sat, 12 Nov 2016 12:15:11 +0000
Message-ID: <18660.c260118759@nixpkgs.nixlore.dev>
In-Reply-To: <18660@nixpkgs.nixlore.dev>
References: <18660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18660#issuecomment-260118759
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `self` is supposed to refer to the final version, i.e. even after some other overrides were (potentially) applied.

It's not terribly useful, but it can come handy in some complex cases... out of the top of my head, say the package/override (conditionally) applies a patch that should be gone by version x and after that you want to additionally apply override of the version to a newer one &ndash; in that case it's better to use `optional self.version` than just `optional version`.
