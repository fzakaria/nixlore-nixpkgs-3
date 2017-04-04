From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Derivation inputs determined by another derivation? (metaprogramming question)
Date: Tue, 04 Apr 2017 11:38:18 +0000
Message-ID: <24590.c291474018@nixpkgs.nixlore.dev>
In-Reply-To: <24590@nixpkgs.nixlore.dev>
References: <24590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24590#issuecomment-291474018
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukego We try to avoid it in nixpkgs because this makes determining and printing build plan impossible (Those will be built...., those will be fetched....), but that's completely okay in general!

EDIT: I meant complete build plan: when IFD, `readFile`-from-derivation and other functions like this are used Nix first builds all those "imported" derivations and then makes the remaining plan.
