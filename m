From: "KnairdA" <KnairdA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfpc fails to play video
Date: Mon, 20 Jan 2020 18:22:34 +0000
Message-ID: <73321.c576386103@nixpkgs.nixlore.dev>
In-Reply-To: <73321@nixpkgs.nixlore.dev>
References: <73321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73321#issuecomment-576386103
X-GitHub-Login: KnairdA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered the same problem. I was able to fix it locally by changing the build inputs of the derivation to:

```nix
  buildInputs = with pkgs; [
    gtk3 libgee poppler librsvg pcre
  ] ++ (with pkgs.gst_all_1; [
    gstreamer
    gst-plugins-base
    (gst-plugins-good.override { gtkSupport = true; }) 
    gst-libav
  ]);
```

Just enabling the GTK support was not sufficient, I also had to add the `gst-libav` package.
