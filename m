From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Tue, 20 Jun 2017 19:06:10 +0000
Message-ID: <26021.c309857366@nixpkgs.nixlore.dev>
In-Reply-To: <26021@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#issuecomment-309857366
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood I'd do `${if hostPlatform.isCygwin then "postPatch" else null} = ...` and keep targeting `master`. Then after this is merged you can clean up in staging. That way, you get to use your changes faster :). I am doing the same thing for my https://github.com/NixOS/nixpkgs/pull/26007
