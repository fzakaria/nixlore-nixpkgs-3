From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tecnoballz: 0.93.1 -> 0.93.1-unstable-2016-05-14, fix build on darwin
Date: Mon, 21 Dec 2026 10:55:17 +0000
Message-ID: <597884.rc5000124103@nixpkgs.nixlore.dev>
In-Reply-To: <597884.rc4999546739@nixpkgs.nixlore.dev>
References: <597884@nixpkgs.nixlore.dev> <597884.rc4999546739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597884#discussion_r5000124103
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tecnoballz/scores-in-config-dir.patch b/pkgs/by-name/te/tecnoballz/scores-in-config-dir.patch
> @@ -0,0 +1,65 @@
> [...]
> +index ad130a6..5e54a3a 100644
> +--- a/src/configfile.cc
> ++++ b/src/configfile.cc
> +@@ -178,6 +178,17 @@ configfile::get_fullpathname ()
> +       conf_dirname += "/.config/" + CONF_DIR_NAME;
> +     }
> +   conf_filename += conf_dirname + "/" + CONF_FILENAME;
> ++  scores_filename = conf_dirname + "/tecnoballz.hi";

tecnoballz hasn't had a commit in 10 years, and an older PR on Powermanga (same author, which has a similar issue) has had no answer since 2022, so I didn't try.

My reasoning was that we didn't have highscores at all before so it seemed reasonable to keep those together with the conf files since the game already created that folder.

I will open a PR for each game upstream doing this change but I am not hopeful the upstream PRs will be merged soon. Your point is right though, and I'd prefer to vendor a patch that might be merged instead of one that upstream doesn't know about. :)
