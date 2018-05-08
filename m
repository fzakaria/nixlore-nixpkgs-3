From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can one control the encoding used by writeText ?
Date: Tue, 08 May 2018 11:37:50 +0000
Message-ID: <39847.c387374250@nixpkgs.nixlore.dev>
In-Reply-To: <39847@nixpkgs.nixlore.dev>
References: <39847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39847#issuecomment-387374250
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: "Unicode" is not an encoding, UTF-8 is. Nix / writeText will pass through any UTF-8 characters in the input. If you want UTF-16 you'll have to convert the string in the builder, e.g. by piping it though `iconv`.
