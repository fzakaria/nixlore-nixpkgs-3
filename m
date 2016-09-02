From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Fri, 02 Sep 2016 08:34:15 +0000
Message-ID: <18194.c244316241@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-244316241
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin `pythonPackages.cryptography` (a legitimate dependency of `ansible2`) uses `pythonPackages.hypothesis` for its testing. It happens to be that `pythonPackages.hypothesis` can be used to test django models and provides a helper module for that (`hypothesis.extra.django`). For someone intending to use only hypothesis “core”, the django dependency is unnecessary. The previous approach was to include all the optional dependencies of hypothesis. Now on, if someone wants to use it to test django models, he will need to depend on hypothesis and add manually depend on django (which he will obviously if he wants to test django models anyway)
