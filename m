From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Mon, 17 Sep 2018 13:20:57 +0000
Message-ID: <46724.rc218064957@nixpkgs.nixlore.dev>
In-Reply-To: <46724.rc217919444@nixpkgs.nixlore.dev>
References: <46724@nixpkgs.nixlore.dev> <46724.rc217919444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46724#discussion_r218064957
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/emby/default.nix b/pkgs/servers/emby/default.nix
> @@ -27,18 +27,18 @@ stdenv.mkDerivation rec {
> [...]
>        --add-flags "$out/bin/MediaBrowser.Server.Mono.exe -ffmpeg ${ffmpeg}/bin/ffmpeg -ffprobe ${ffmpeg}/bin/ffprobe"
>    '';
>  
>    meta = {
>      description = "MediaBrowser - Bring together your videos, music, photos, and live television";
> -    homepage = https://emby.media/;
> -    license = stdenv.lib.licenses.gpl2;
> +    homepage    = https://emby.media/;

Which other contributor? Horizontal alignment is bad because it 

- obscures history (`git blame`)
- makes diffs harder to read (what was actually changed)
- creates merge conflicts
- has to be maintained in the future

Instead if you do want horizontal alignment, you should get a plugin for your editor/IDE that shows lines aligned but does not actually change the source.

I agree with your point that there is no formal style guide, but since I'm opposed to this and I think its not just preference but actually worse in practice, I won't merge this. Someone else may of course.
