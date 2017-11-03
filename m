From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sourceRoot` requires specifing the base directory?
Date: Fri, 03 Nov 2017 04:41:29 +0000
Message-ID: <31172.c341621518@nixpkgs.nixlore.dev>
In-Reply-To: <31172@nixpkgs.nixlore.dev>
References: <31172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31172#issuecomment-341621518
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, so @edolstra has recently decided to use the string `"source"` instead of the directory name for the base name of paths (such as `./.`, `../.` , `../something` etc). This will be in Nix 1.12. In your case `sourceRoot = "hackeraudit/web"` will become `sourceRoot = "source/web"`. You can use `setSourceRoot` to be compatible with both versions: https://github.com/NixOS/nixpkgs/pull/31106#issuecomment-341284252
