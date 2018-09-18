From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.52 -> 2.1.4
Date: Tue, 18 Sep 2018 07:30:41 +0000
Message-ID: <46599.rc218324608@nixpkgs.nixlore.dev>
In-Reply-To: <46599.patch.80026775de8d@nixpkgs.nixlore.dev>
References: <46599@nixpkgs.nixlore.dev> <46599.patch.80026775de8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46599#discussion_r218324608
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/fix-paths.patch b/pkgs/games/anki/fix-paths.patch
> @@ -1,99 +1,105 @@
> [...]
> - 
> +
>  +lameCmd = "@lame@/bin/lame"
>   processingChain = [
> --    ["lame", "rec.wav", processingDst, "--noreplaygain", "--quiet"],
> -+    [lameCmd, "rec.wav", processingDst, "--noreplaygain", "--quiet"],
> +-    ["lame", processingSrc, processingDst, "--noreplaygain", "--quiet"],
> ++    [lameCmd, processingSrc, processingDst, "--noreplaygain", "--quiet"],

Because we have to wrap python applications anyway, you can also add `lame` to PATH by setting `makeWrapperArgs`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/backup/borg/default.nix#L31

Same for mplayer. This way we reduce the number of patches.
