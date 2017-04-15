From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdrive: init at 2.1.0
Date: Sat, 15 Apr 2017 14:55:48 +0000
Message-ID: <24848.rc111666589@nixpkgs.nixlore.dev>
In-Reply-To: <24848.rc111369442@nixpkgs.nixlore.dev>
References: <24848@nixpkgs.nixlore.dev> <24848.rc111369442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24848#discussion_r111666589
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gdrive/default.nix b/pkgs/applications/networking/gdrive/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit rev;
> +  };
> +
> +  meta = with stdenv.lib; {
> +    homepage    = https://github.com/prasmussen/gdrive;
> +    description = "A command line utility for interacting with Google Drive";
> +    platforms   = platforms.linux;
> +    license     = licenses.mit;

IMHO, preferably in a separate commit. So commit 1: add lib/maintainers.entry, commit 2: add package using your new entry in maintainers.nix.

Reasoning: sometimes when backporting to the stable branch, it's nice if the maintainers entry is decoupled from other changes.
