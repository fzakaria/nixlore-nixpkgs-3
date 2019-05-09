From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Thu, 09 May 2019 20:45:23 +0000
Message-ID: <24844.c491059510@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-491059510
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 I think you're not making enough samples :) I compared running `${coreutils}/bin/echo hello` 1000 times, and it does seem to make a significant difference — the hello from unmodified nixpkgs takes about 1.0s on my server machine and the hello from your patched nixpkgs takes about 0.7s. These figures are quite stable.

That said, this is mostly orthogonal to the general search issue and doesn't fix the quadratic behaviour of the library search, only providing a linear improvement in load speed. It may also have significant detrimental performance effects on software that *does* provide hwcap-specific libraries.
