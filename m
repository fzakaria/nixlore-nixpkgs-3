From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfcrop, contained in texlive's collection-binextra misses a runtime dependency to ghostscript
Date: Sat, 19 Aug 2017 19:52:16 +0000
Message-ID: <28411.c323544234@nixpkgs.nixlore.dev>
In-Reply-To: <28411@nixpkgs.nixlore.dev>
References: <28411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28411#issuecomment-323544234
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that I think this is a bug, a user should not have to manually declare a *dependency* in their configuration for a package that they want to use. I'm not sure there is a better way instead of just patching the source code to replace all calls to ghostscript with the nix variable that points to the ghostscript interpreter. I'm not sure how to do that though, and would also like to know how to do this for myself if anyone knows how. My idea would be to have a nix expression somehow generate a patch file (which Nix would then use to patch the source code before building/installing).

For this case in particular, I think the patch could instead simply set the `$::opt_gscmd` variable at L142. I'm not sure if that would still work for pdfcrop's restricted mode though (see L627-L631).
