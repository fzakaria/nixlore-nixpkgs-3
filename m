From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bepasty: make it a package again
Date: Sun, 08 Apr 2018 06:06:12 +0000
Message-ID: <38300.c379523421@nixpkgs.nixlore.dev>
In-Reply-To: <38300@nixpkgs.nixlore.dev>
References: <38300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38300#issuecomment-379523421
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an interesting issue. Bepasty is a server, so considered an `application`. The service works by creating and setting the `PYTHONPATH` environment variable, pointing to a a Python env. `buildEnv` will only include libraries and not applications.

I think the solution here is indeed to revert back to `buildPythonPackage`.

@Lassulus can you include a comment stating that `buildPythonPackage` needs to be used with a reference to this PR?
