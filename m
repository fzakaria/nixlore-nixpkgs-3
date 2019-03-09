From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csound-qt 0.9.6-beta2 -> 0.9.6-beta3, plus python-qt include changes
Date: Sat, 09 Mar 2019 18:40:45 +0000
Message-ID: <56050.rc264009806@nixpkgs.nixlore.dev>
In-Reply-To: <56050.rc263215015@nixpkgs.nixlore.dev>
References: <56050@nixpkgs.nixlore.dev> <56050.rc263215015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56050#discussion_r264009806
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/csound/csound-qt/examplepath.patch b/pkgs/applications/audio/csound/csound-qt/examplepath.patch
> @@ -0,0 +1,41 @@
> [...]
> ++
> +     possiblePaths << qApp->applicationDirPath() + "/Examples/" << "~/.local/share/csoundqt/Examples/"
> +                   << "/usr/share/csoundqt/Examples/" << qApp->applicationDirPath() + "/../src/Examples/"
> +                   << qApp->applicationDirPath() + "/../../csoundqt/src/Examples/"
> +                   <<  "/../../qutecsound/src/Examples/"
> +-                  << "~/.local/share/qutecsound/Examples/" << "/usr/share/qutecsound/Examples/";
> ++                  << "~/.local/share/qutecsound/Examples/" << "/usr/share/qutecsound/Examples/"
> ++                  << qApp->applicationDirPath() + "/../share/csoundqt/Examples/";

Didn't know about fetchpatch, thanks for letting me know, also read that it's the recommended way.
