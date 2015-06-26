From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a stdenv that doesn't depend on GCC
Date: Fri, 26 Jun 2015 14:07:44 +0000
Message-ID: <7118.c115701409@nixpkgs.nixlore.dev>
In-Reply-To: <7118@nixpkgs.nixlore.dev>
References: <7118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7118#issuecomment-115701409
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra this isn't ideal, but it might be nicer than alternatives: adopt the Apple approach of putting a dummy `gcc` (or just `cc`) and related build tools in the path that do nothing but fail and tell you what to do if you want a proper environment. Not the best user experience, but better than a failure without help.
