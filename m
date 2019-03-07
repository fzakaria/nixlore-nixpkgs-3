From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csound-qt 0.9.6-beta2 -> 0.9.6-beta3, plus python-qt include changes
Date: Thu, 07 Mar 2019 02:18:36 +0000
Message-ID: <56050.rc263215015@nixpkgs.nixlore.dev>
In-Reply-To: <56050@nixpkgs.nixlore.dev>
References: <56050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56050#discussion_r263215015
X-GitHub-Login: veprbl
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

Do you mind sending this patch upstream also?
