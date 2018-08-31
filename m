From: "xplat" <xplat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 1.2.2 -> 2.0.0
Date: Fri, 31 Aug 2018 14:13:01 +0000
Message-ID: <45806.c417677040@nixpkgs.nixlore.dev>
In-Reply-To: <45806@nixpkgs.nixlore.dev>
References: <45806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45806#issuecomment-417677040
X-GitHub-Login: xplat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eugh.  Not sure what's up with aarch64-linux, but the Darwin failure is due to my attempt to merge in 06c7d4d40dc77c79e50b54282345c1d71a1ac058 ... semantically, the assumption that OPAM will try to pull in the stuff it needs for a successful default `opam init` instead of leaving that up to the user.  OPAM 2 uses a different sandboxing method on Darwin...
