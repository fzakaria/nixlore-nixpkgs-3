From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: add setup hook populating GETTEXTDATADIRS
Date: Mon, 04 Dec 2017 05:05:15 +0000
Message-ID: <32299.c348861557@nixpkgs.nixlore.dev>
In-Reply-To: <32299@nixpkgs.nixlore.dev>
References: <32299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32299#issuecomment-348861557
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most hooks run once during the build, env hooks run once for each native build input (which includes `buildInputs` unless cross compiling) with the store path to the input as the first argument: https://github.com/NixOS/nixpkgs/blob/d747c273876f07bd2649f7dd25dba5bbbc9bffd9/pkgs/stdenv/generic/setup.sh#L394-L409
