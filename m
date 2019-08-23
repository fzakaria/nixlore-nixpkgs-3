From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbguard-nox: init at 0.7.4
Date: Fri, 23 Aug 2019 14:14:52 +0000
Message-ID: <63539.rc317152313@nixpkgs.nixlore.dev>
In-Reply-To: <63539.rc317134057@nixpkgs.nixlore.dev>
References: <63539@nixpkgs.nixlore.dev> <63539.rc317134057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63539#discussion_r317152313
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbguard/default.nix b/pkgs/os-specific/linux/usbguard/default.nix
> @@ -23,10 +26,9 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [
> -    libxslt
> -    asciidoctor

@srhb 

- asciidoctor: usbguard 0.7.3 moved from asciidoctor to asciidoc, but the build fails with asciidoc present
- pandoc: not used except in `src/Tests/Source/CheckScripts/spell-check.sh` which doesn't appear to be run

Thanks for the review.
