From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start FreeCAD on Debian
Date: Wed, 03 Jun 2020 21:22:21 +0000
Message-ID: <73725.c638469142@nixpkgs.nixlore.dev>
In-Reply-To: <73725@nixpkgs.nixlore.dev>
References: <73725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73725#issuecomment-638469142
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More or less as expected, you have a newer and more advanced system `fonts.conf` than our Fontconfig packages knows how to handle.
> 
> You could try setting `$FONTCONFIG_FILE` to point to the output of building something like
> 
> ```
> makeFontsConf {
>       fontDirectories = [
>         carlito dejavu_fonts
>         freefont_ttf xorg.fontmiscmisc
>         liberation_ttf_v1liberation_ttf_v2
>       ];
>     }
> ```

I am also having the problem this issue is about. Can somebody provide a complete `.nix` file that'll execute the above command, along with the `nix-env` invocation for it? For a beginner like me it'll take trial and error to figure it out otherwise.
