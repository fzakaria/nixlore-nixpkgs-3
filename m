From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectm: adopt, Qt{4->5}, {2->3}1.3, patch rpath, clean-up closure
Date: Mon, 25 May 2020 19:32:42 +0000
Message-ID: <82427.rc430055490@nixpkgs.nixlore.dev>
In-Reply-To: <82427.patch.b830e120315d@nixpkgs.nixlore.dev>
References: <82427@nixpkgs.nixlore.dev> <82427.patch.b830e120315d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82427#discussion_r430055490
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/projectm/default.nix b/pkgs/applications/audio/projectm/default.nix
> @@ -1,57 +1,63 @@
> [...]
> +    done
> +    wrapQtApp $out/bin/projectM-pulseaudio
> +    rm $out/bin/projectM-unittest
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/projectM-visualizer/projectm";
> +    description = "Cross-platform Milkdrop-compatible music visualizer.";

```suggestion
    description = "Cross-platform Milkdrop-compatible music visualizer";
```
