From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xournalpp: init at 1.0.8
Date: Mon, 04 Mar 2019 12:30:53 +0000
Message-ID: <56748.rc262039382@nixpkgs.nixlore.dev>
In-Reply-To: <56748@nixpkgs.nixlore.dev>
References: <56748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56748#discussion_r262039382
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/xournalpp/default.nix b/pkgs/applications/editors/xournalpp/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  # The top-level CMakeLists.txt has a file path that contains `/usr/bin/`,
> +  # which `fixCmakeFiles` will helpfully replace with /var/empty. We disable
> +  # that step, run it manually, and then un-patch that line prior to
> +  # configuring.
> +  dontFixCmake = true;
> +  preConfigure = ''
> +    fixCmakeFiles .
> +    sed -e 's|var/empty/local/bin/xopp-recording.sh|usr/local/bin/xopp-recording.sh|g' CMakeLists.txt > CMakeLists.txt.tmp

What is `xopp-recording.sh` in first place?

https://github.com/xournalpp/xournalpp/pull/446/files looks like it's some shell script shipped with xournalpp (which currently doesn't work on nixos either, as it hardcodes bash and assumes to be able to call some binaries).

Personally, I think this belongs to `/usr/libexec/xournalpp` instead of `/usr/local/bin` - maybe we can improve upstream in that regard? (and make the recording feature conditional in nixpkgs?)
