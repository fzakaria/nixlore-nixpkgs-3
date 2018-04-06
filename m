From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling for mingw doesn't find gcc DLLs
Date: Fri, 06 Apr 2018 07:22:31 +0000
Message-ID: <38451.c379170328@nixpkgs.nixlore.dev>
In-Reply-To: <38451@nixpkgs.nixlore.dev>
References: <38451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38451#issuecomment-379170328
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libssp-0.dll`, is the stack-protecting logic. I'd suggest to just set `hardeningDisable = [ "stackprotector" ];`. See also: [nix-hs-hello-windows/config.nix#L9-L22](https://github.com/input-output-hk/nix-hs-hello-windows/blob/8006efc59713898d37e68a4b6ff750a1d96c6eaf/config.nix#L9-L22).

In general, I think for cross compilation we really want fully static, and stay out of the dynamic mess. For windows, in general you likely want to fetch the referenced `dll`s and ship them alongside the binary (copy).
