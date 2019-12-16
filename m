From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide a working pygmentex executable
Date: Mon, 16 Dec 2019 18:20:37 +0000
Message-ID: <75730.rc358389521@nixpkgs.nixlore.dev>
In-Reply-To: <75730.rc358021401@nixpkgs.nixlore.dev>
References: <75730@nixpkgs.nixlore.dev> <75730.rc358021401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75730#discussion_r358389521
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -333,6 +333,7 @@ mapAliases ({
>    ppl-address-book = throw "deprecated in 2019-05-02: abandoned by upstream.";
>    processing3 = processing; # added 2019-08-16
>    procps-ng = procps; # added 2018-06-08
> +  pygmentex = texlive.bin.pygmentex; # added 2019-12-15

Well, I believe this PR will improve user experience by providing a working python script. However I also care about backward compatibility. The workaround from #10885 is old, simple and expected to be widely used, and the good news is that it should not break with this alias. Supporting the workaround suggested in #56063 would require adding the legacy stuff to `texlive.bin.pygmentex`, which I would like to avoid.
