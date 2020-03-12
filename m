From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.withPackages: propagatedBuildInputs don't populate site-packages
Date: Thu, 12 Mar 2020 08:37:55 +0000
Message-ID: <67211.c598068263@nixpkgs.nixlore.dev>
In-Reply-To: <67211@nixpkgs.nixlore.dev>
References: <67211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67211#issuecomment-598068263
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`overridePythonAttrs` needs to be used instead of `overrideAttrs` so `toPythonModule` gets called again and `passthru.requiredPythonModules` is updated.
