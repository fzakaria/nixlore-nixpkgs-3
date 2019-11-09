From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow build is broken on master
Date: Sat, 09 Nov 2019 18:29:03 +0000
Message-ID: <71578.c552125181@nixpkgs.nixlore.dev>
In-Reply-To: <71578@nixpkgs.nixlore.dev>
References: <71578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71578#issuecomment-552125181
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm assuming it's for cuda, they rely on shared libraries that are built as part of nvidia_x11 package

For building, cudatoolkit provides some stubs to satisfy the linker during build time, so nvidia_x11 should really not be a buildInput.
