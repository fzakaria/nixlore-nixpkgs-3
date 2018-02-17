From: "Witiko" <Witiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tex-gyre: init at ~2.005
Date: Sat, 17 Feb 2018 01:56:54 +0000
Message-ID: <35028.c366406559@nixpkgs.nixlore.dev>
In-Reply-To: <35028@nixpkgs.nixlore.dev>
References: <35028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35028#issuecomment-366406559
X-GitHub-Login: Witiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to change the file name to the `TeX Gyre Pagella Math` font name?

Actually, I would much rather circumvent Fontconfig altogether and load even the text fonts by their file names. The CTAN font file names rarely change, but the font loader can be easily broken (e.g. by removing the `/etc/fonts/conf.d` mappings) and differs between various operating systems. It is an additional level of indirection that makes `fithesis` more fragile. Would this change make things more difficult for you?
