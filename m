From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splix: 2.0.0 -> svn-r315
Date: Fri, 22 Jan 2016 10:17:27 +0000
Message-ID: <12532.c173870074@nixpkgs.nixlore.dev>
In-Reply-To: <12532@nixpkgs.nixlore.dev>
References: <12532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12532#issuecomment-173870074
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove the indirection that chooses one or the other package based on a `config` variable. Instead, please add `svn.nix` containing the SVN build as an independent expression that lives next to the `default.nix` expression. Then add another attribute, say `splixUnstable` in `all-packages.nix` that refers to the SVN version instead of the released one.
