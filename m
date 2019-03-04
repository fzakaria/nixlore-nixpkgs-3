From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xournalpp: init at 1.0.8
Date: Mon, 04 Mar 2019 12:54:34 +0000
Message-ID: <56748.rc262046333@nixpkgs.nixlore.dev>
In-Reply-To: <56748.rc262039382@nixpkgs.nixlore.dev>
References: <56748@nixpkgs.nixlore.dev> <56748.rc262039382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56748#discussion_r262046333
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

reading up on https://github.com/xournalpp/xournalpp/commit/d417619c26777fca6f80c7421cfc5a9d02b7e458, and after a fulltextsearch on latest master, it seems the scary xopp-recording.sh script isn't called anymore, but portaudio is used to record.

I opened https://github.com/xournalpp/xournalpp/pull/956 to remove it from the repo and `CMakeLists.txt`, so we shouldn't need to hack `CmakeLists.txt` anymore.

Can you add this patch to `patches`?
