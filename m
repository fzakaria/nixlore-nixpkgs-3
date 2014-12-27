From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Sat, 27 Dec 2014 14:26:39 +0000
Message-ID: <2281.c68179773@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-68179773
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nukama that'd need someone to provide a "golden profile". Then you'd have to trust that a binary blob:
1. is what it says it is
2. is safe (I'm afraid the GCC code that loads profiles for PGO might assume good input)

Plus, it's stdenv so you'd probably want 2 version of the whole OS: PGO one and paranoid one :-P
