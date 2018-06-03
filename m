From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How are you supposed to use fetchpatch?
Date: Sun, 03 Jun 2018 16:25:01 +0000
Message-ID: <41401.c394173658@nixpkgs.nixlore.dev>
In-Reply-To: <41401@nixpkgs.nixlore.dev>
References: <41401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41401#issuecomment-394173658
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the content of a patch provided by GitHub api should not change, details like the patch header are not guaranteed to stay the same. For that reason `fetchpath` tries to normalize the patch using `filterdiff` after downloading it:

https://github.com/NixOS/nixpkgs/blob/646767e9615bd3fff5d0765f011393008d31bc4d/pkgs/build-support/fetchpatch/default.nix#L10-L30
