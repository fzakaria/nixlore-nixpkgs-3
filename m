From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] callCabal2nix: Don't rebuild unchanged cabal file (Fixed #23880)
Date: Tue, 05 Dec 2017 14:01:21 +0000
Message-ID: <30751.c349312439@nixpkgs.nixlore.dev>
In-Reply-To: <30751@nixpkgs.nixlore.dev>
References: <30751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30751#issuecomment-349312439
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PierreR That should work given this change no problem. Notice that it overrides the src field to put back the src argument; if that src is different, it will yield a different derivation, even if the cabal file is unchanged.
