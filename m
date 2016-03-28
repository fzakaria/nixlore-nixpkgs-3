From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Directories created from fetchFromGitHub are not writable
Date: Mon, 28 Mar 2016 21:21:13 +0000
Message-ID: <14277.c202585175@nixpkgs.nixlore.dev>
In-Reply-To: <14277@nixpkgs.nixlore.dev>
References: <14277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14277#issuecomment-202585175
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchFromGitHub`, `fetchurl` both use `derivation` primitive, which creates read-only directories. You have to create a new derivation and copy both sources there.
