From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutter: fix file picker crash with GTK
Date: Sat, 12 Dec 2026 23:45:36 +0000
Message-ID: <532917.rc4901300693@nixpkgs.nixlore.dev>
In-Reply-To: <532917.patch.f2de1d9c6360@nixpkgs.nixlore.dev>
References: <532917@nixpkgs.nixlore.dev> <532917.patch.f2de1d9c6360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532917#discussion_r4901300693
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212234536.T2B7UHbKkaGm57yctsQ8HPUxVRbqcc6BGMBH0SWS_wc@z>

> diff --git a/pkgs/by-name/cu/cutter/package.nix b/pkgs/by-name/cu/cutter/package.nix

Welcome to nixpkgs!

please pass `gappsWrapperArgs` to `qtWrapperArgs` to avoid double wrapping

see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/gnome.section.md?plain=1#L191

```suggestion
    preBuild = ''
      qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
    '';

    dontWrapGApps = true;
    preFixup = ''
      qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
    '';
```
