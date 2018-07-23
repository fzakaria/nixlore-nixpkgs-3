From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lesspipe: add missing dependency on 'file'
Date: Mon, 23 Jul 2018 11:02:30 +0000
Message-ID: <43985.c407020136@nixpkgs.nixlore.dev>
In-Reply-To: <43985@nixpkgs.nixlore.dev>
References: <43985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43985#issuecomment-407020136
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`makeWrapper` is required to extend the PATH of lesspipe to have file available at runtime:

https://github.com/NixOS/nixpkgs/blob/3fdde25b4c3c7c7962c6e92109d5f4d62f134fc8/pkgs/development/tools/ronn/default.nix#L18

`file` is mentioned as required program in lesspipe, so this should be fine: https://github.com/wofr06/lesspipe
