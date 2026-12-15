From: "dishu305" <dishu305@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freedv: RADEV1 mode fails to find numpy and closes
Date: Tue, 15 Dec 2026 12:06:17 +0000
Message-ID: <503972.c7734324216@nixpkgs.nixlore.dev>
In-Reply-To: <503972@nixpkgs.nixlore.dev>
References: <503972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503972#issuecomment-7734324216
X-GitHub-Login: dishu305
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @maintainers ,
I’d like to work on this issue. Based on my analysis, the root cause is that the freedv binary operates in a pure Nix environment and cannot locate the numpy package at runtime for its internal Python scripts.
My proposed approach to fix this:

1. Add python3 and python3Packages.numpy to the buildInputs of the derivation.
2. Add makeWrapper to nativeBuildInputs.
3. Add a postInstall hook to wrap the binary and inject the correct path:

`postInstall = ''
  wrapProgram $out/bin/freedv \
    --prefix PYTHONPATH : "${python3Packages.numpy}/${python3.sitePackages}"
'';`

4. Test the fix locally using nix build .#freedv and verify the RADEV1 mode no longer crashes.
Does this approach align with Nixpkgs packaging standards for this type of issue? If so, I will proceed with implementing it and opening a Draft PR. Thank you!
