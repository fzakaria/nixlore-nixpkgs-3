From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Sat, 15 Apr 2017 16:46:19 +0000
Message-ID: <24844.c294304590@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-294304590
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a WIP patch for haskellPackages, using @dezgeg’s patch for `patchelf`.
https://github.com/Profpatsch/nixpkgs/commit/93cfe6eb53364d3b8ca617fb9323c6f1b46ad284

It fails because of broken ELF binaries, though. Probably a bug in the patchelf `.dynstr` size handling.
