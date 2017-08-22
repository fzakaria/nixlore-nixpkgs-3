From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The gitlab option services.gitlab.initialRootPassword doesn't handle special characters
Date: Tue, 22 Aug 2017 16:34:00 +0000
Message-ID: <28095.c324081896@nixpkgs.nixlore.dev>
In-Reply-To: <28095@nixpkgs.nixlore.dev>
References: <28095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28095#issuecomment-324081896
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$` is a special character in nix strings used for interpolation "${nix expression}". I'm guessing this is what the problem is. Can you try adding a `\` before the `$` and see if that resolves the issue?
