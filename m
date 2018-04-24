From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub inconsistent hash
Date: Tue, 24 Apr 2018 20:26:21 +0000
Message-ID: <39308.c384068322@nixpkgs.nixlore.dev>
In-Reply-To: <39308@nixpkgs.nixlore.dev>
References: <39308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39308#issuecomment-384068322
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, Darling has a case overlap:

https://github.com/darlinghq/darling/blob/master/src/libm/Source/Intel/xmmLibm_Prefix.h

vs. 

https://github.com/darlinghq/darling/blob/master/src/libm/Source/Intel/xmmLibm_prefix.h

The uppercase one is a symlink to the lowercase one. Just clone the repo on a Mac (or case-insensitive filesystem) and Git will instantly tell you there's an unstaged change, because while cloning it overwrites one file with the other.
