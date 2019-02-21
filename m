From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopencl: fix build
Date: Thu, 21 Feb 2019 17:24:52 +0000
Message-ID: <56082.c466088494@nixpkgs.nixlore.dev>
In-Reply-To: <56082@nixpkgs.nixlore.dev>
References: <56082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56082#issuecomment-466088494
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pybind11/__init__.py:get_include` needs to be fixed because it returns the path to the headers folder of `${python3}` instead of `${python3.pkgs.pybind11}`.
