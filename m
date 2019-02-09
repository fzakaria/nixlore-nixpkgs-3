From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch doesn't notice changes to other arguments
Date: Sat, 09 Feb 2019 02:49:51 +0000
Message-ID: <48567.c462006886@nixpkgs.nixlore.dev>
In-Reply-To: <48567@nixpkgs.nixlore.dev>
References: <48567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48567#issuecomment-462006886
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 The point of `fetchpatch` (as opposed to `fetchurl`) is actually that it normalizes the patch contents. It's designed for when upstream patches sometimes vary in meaningless ways, like hunks being reordered or similar. So I think the fact that the `sha256` encompasses the whole derivation is by-design.

Do you think there is a way for us to make this more explicit and less surprising? I can see only making this explicit in [the manual](https://nixos.org/nixpkgs/manual/#sec-patches), and would therefore suggest using this issue to track adding a sentence mentioning it to the manual.
