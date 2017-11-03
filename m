From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sourceRoot` requires specifing the base directory?
Date: Fri, 03 Nov 2017 05:02:45 +0000
Message-ID: <31172.c341623141@nixpkgs.nixlore.dev>
In-Reply-To: <31172@nixpkgs.nixlore.dev>
References: <31172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31172#issuecomment-341623141
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose that this is for consistency and simplicity of the [implementation](https://github.com/NixOS/nixpkgs/blob/cfafd6f5a819472911eaf2650b50a62f0c143e3e/pkgs/stdenv/generic/setup.sh#L635): some packages have multiple `srcs`, some `src`s are files rather than directories. Currently they are all copied or unpacked into the build directory, and then if it contains just one directory, it is selected as the default `sourceRoot`, otherwise you have to specify it manually.
