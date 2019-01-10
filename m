From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] singularity: 2.6.0 -> 3.0.1
Date: Thu, 10 Jan 2019 03:24:26 +0000
Message-ID: <50939.c452957029@nixpkgs.nixlore.dev>
In-Reply-To: <50939@nixpkgs.nixlore.dev>
References: <50939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50939#issuecomment-452957029
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Singularity has it's own configuration and build process different from most go packages. A custom config script generates makefiles which eventually call `go build` and `go run` during the build. Their build process requires some patching to stop it trying to fetch dependencies itself, not use dependencies it ships with, and prevent the install process from installing SUID binaries. I initially started trying to use buildGoPackage but ended up using a standard builder because it mostly doesn't apply to the Singularity build process.
