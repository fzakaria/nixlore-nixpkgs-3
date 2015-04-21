From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'nix-env -qP' returns numbers instead of package attr names
Date: Tue, 21 Apr 2015 15:14:42 +0000
Message-ID: <7497.c94834817@nixpkgs.nixlore.dev>
In-Reply-To: <7497@nixpkgs.nixlore.dev>
References: <7497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7497#issuecomment-94834817
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is because we currently don't store attribute names in the generated `manifest.nix` file in user environments. Instead `manifest.nix` is a list of packages, hence the numbers.
