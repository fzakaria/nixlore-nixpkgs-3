From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 08 Aug 2017 07:20:21 +0000
Message-ID: <28029.c320872701@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-320872701
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you move hardening args before command line args, now that hardening is not enabled outside nix-build environment? AFAIK programs often overspecify `-O` flags, and `-O1` or `-O0` will mess with hardening.
