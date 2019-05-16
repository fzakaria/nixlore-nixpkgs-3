From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Thu, 16 May 2019 17:01:55 +0000
Message-ID: <61438.rc284807166@nixpkgs.nixlore.dev>
In-Reply-To: <61438.patch.72330fc275a7@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.patch.72330fc275a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r284807166
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scylladb/seastar-configure-script-paths.patch b/pkgs/servers/scylladb/seastar-configure-script-paths.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/seastar/configure.py
> ++++ b/seastar/configure.py
> +@@ -924,7 +924,7 @@ with open(buildfile, 'w') as f:
> +             command = ragel -G2 -o $out $in && sed -i -e '1h;2,$$H;$$!d;g' -re 's/static const char _nfa[^;]*;//g' $out
> +             description = RAGEL $out
> +         rule gen
> +-            command = /bin/echo -e $text > $out
> ++            command = echo -e $text > $out

I can't find /bin/echo in the upstream source, is this patch really needed?
