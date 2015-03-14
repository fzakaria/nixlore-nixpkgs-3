From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl should try a different mirror if the original returned unexpected contents
Date: Sat, 14 Mar 2015 13:25:37 +0000
Message-ID: <2284.c80466449@nixpkgs.nixlore.dev>
In-Reply-To: <2284@nixpkgs.nixlore.dev>
References: <2284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2284#issuecomment-80466449
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The complication here is that the derivation itself does **not** check the hash. That's what nix does after it finishes (just as for any fixed-output derivation). Consequently, if we add the check inside, it will always be performed twice independently (at least), which seems a waste.
