From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Sat, 07 May 2016 10:57:02 +0000
Message-ID: <14907.c217628644@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-217628644
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That filtering was there on master already, probably for ages. I thought it's clear that underscore-starting variables are considered "hidden", i.e. not to be used normally.

Personally, I think that using the shell `substituteAll` function isn't good, and we should mostly replace it by something less error prone, perhaps improved `pkgs.substituteAll`.
