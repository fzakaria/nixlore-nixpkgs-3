From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbed-cli: 1.9.1 -> 1.10.2
Date: Fri, 10 Jan 2020 21:35:49 +0000
Message-ID: <68947.c573214727@nixpkgs.nixlore.dev>
In-Reply-To: <68947@nixpkgs.nixlore.dev>
References: <68947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68947#issuecomment-573214727
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, so far I did not have much success using the Nix package and myself resort to using a Docker image:
https://github.com/rvolosatovs/infrastructure/blob/6d6ef8f9694efd8df4954552355f5ae4900dd7b9/nixpkgs/external/dockerfiles/Dockerfile.mbed#L1-L25
https://github.com/rvolosatovs/infrastructure/blob/6d6ef8f9694efd8df4954552355f5ae4900dd7b9/nixpkgs/overlays.nix#L197-L201

Ideally I would want to be able to just add the `mbed` package directly in `shell.nix` of my projects and use it, but the `pip` (obviously) fails and compilation of projects also failed for me before. Have not tested yet with the version in this PR.

I don't really know how to make it work.
