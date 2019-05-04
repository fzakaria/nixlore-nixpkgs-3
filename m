From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetrap: use bundlerApp
Date: Sat, 04 May 2019 12:59:44 +0000
Message-ID: <60517.rc280980943@nixpkgs.nixlore.dev>
In-Reply-To: <60517.patch.44a554792d58@nixpkgs.nixlore.dev>
References: <60517@nixpkgs.nixlore.dev> <60517.patch.44a554792d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60517#discussion_r280980943
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timetrap/default.nix b/pkgs/applications/office/timetrap/default.nix
> @@ -1,17 +1,15 @@
> [...]
>      description = "A simple command line time tracker written in ruby";
> -    homepage = https://github.com/samg/timetrap;
> -    license = licenses.mit;
> -    maintainers = [ maintainers.jerith666 ];
> +    homepage    = https://github.com/samg/timetrap;
> +    license     = licenses.mit;
> +    maintainers = with maintainers; [ jerith666 manveru ];
> +    platforms   = platforms.unix;

Any reason for this not to be `platforms.all`?
