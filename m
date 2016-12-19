From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zim broken (maybe other Python apps)
Date: Mon, 19 Dec 2016 09:10:14 +0000
Message-ID: <21270.c267915555@nixpkgs.nixlore.dev>
In-Reply-To: <21270@nixpkgs.nixlore.dev>
References: <21270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21270#issuecomment-267915555
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short answer: `zim` doesn't work because nobody maintains it.

Long answer: `wrapPythonPrograms` is now handled by `mkPythonDerivation` which `buildPythonApplication` calls. This `zim` expression calls `wrapPythonPrograms` again, but it shouldn't.
