From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pax-utils: Out of bounds read fix
Date: Wed, 22 Mar 2017 13:59:04 +0000
Message-ID: <24186.c288406366@nixpkgs.nixlore.dev>
In-Reply-To: <24186@nixpkgs.nixlore.dev>
References: <24186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24186#issuecomment-288406366
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Why not just take the upstream `master`? I read the patch, it seems reasonable.

I agree that the problem seems to be exploitable mainly if you process the ELF files under a more privileged (maybe in terms of accessible data) user account than the account that will run them afterwards. No such situation is encouraged in Nix*.
