From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: quoted arguments in curlOpts don't work
Date: Mon, 11 Jun 2018 03:14:52 +0000
Message-ID: <41820.c396111432@nixpkgs.nixlore.dev>
In-Reply-To: <41820@nixpkgs.nixlore.dev>
References: <41820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41820#issuecomment-396111432
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems difficult to support. You could use `-H PRIVATE-TOKEN:XXXXXXX` or `-H @headers.txt` (e.g. `-H @${writeText "headers.txt" "PRIVATE-TOKEN: XXXXXXX"}`) instead.
