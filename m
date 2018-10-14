From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generators: make toPretty handle floats correctly
Date: Sun, 14 Oct 2018 12:26:42 +0000
Message-ID: <48328.c429622293@nixpkgs.nixlore.dev>
In-Reply-To: <48328@nixpkgs.nixlore.dev>
References: <48328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48328#issuecomment-429622293
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, anyway when you `toPretty` a string with `"` in it it returns a value that doesn't parse as nix code (because the `"` isn't escaped), so I'd think it's really done only for user-facing output and it's better to display something than just crash? :) (also, you forgot the `toString` in your example here)
