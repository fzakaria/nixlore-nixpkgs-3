From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonPackage sets LANG unconditionally
Date: Sat, 23 Mar 2019 07:32:09 +0000
Message-ID: <57911.c475847748@nixpkgs.nixlore.dev>
In-Reply-To: <57911@nixpkgs.nixlore.dev>
References: <57911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57911#issuecomment-475847748
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't find where this happens in the code, and I'm having difficulty proving it empirically.

Seems like I was wrong there. By default we export `LANG=`. Add `--pure` to your command.

> At present, this locale does not appear to exist on NixOS (unstable). 

This has now been fixed.
