From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Tue, 21 Aug 2018 11:51:44 +0000
Message-ID: <41147.c414647512@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-414647512
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Indeed, for cases where mirrors are used, curl is still being used as a fallback:

https://github.com/NixOS/nixpkgs/blob/2a5e4126170dfc8ee1d2ee419b39d08b1fa18494/pkgs/build-support/fetchurl/default.nix#L55-L67

`fetchTarball` is already built-in right? I thought `fetchzip` is used in fewer cases.

Would you say these features need to be implemented in Nix before moving over using fallbacks like this PR does?
