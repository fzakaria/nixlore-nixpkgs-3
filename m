From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: make build reproducible and fix compiler wrappers
Date: Fri, 04 Oct 2019 07:17:42 +0000
Message-ID: <58964.c538276247@nixpkgs.nixlore.dev>
In-Reply-To: <58964@nixpkgs.nixlore.dev>
References: <58964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58964#issuecomment-538276247
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar setting `OMPI_CXX` should override the C++ compiler. To avoid problems with different libstdc++ versions you could also override the `stdenv` of openmpi. That way your application and `openmpi` are built with the same compiler.
