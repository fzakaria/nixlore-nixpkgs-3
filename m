From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How are you supposed to use fetchpatch?
Date: Thu, 11 Oct 2018 20:18:52 +0000
Message-ID: <41401.c429103734@nixpkgs.nixlore.dev>
In-Reply-To: <41401@nixpkgs.nixlore.dev>
References: <41401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41401#issuecomment-429103734
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qolii well, that is how fixed-output derivations are supposed to work – the hash of the derivation is based solely on the value of its `sha256` attribute. The only way we could ensure the hash matches the expression would be to build (download) the expression during every evaluation, which would defeat the purpose of fixed-output derivations.
