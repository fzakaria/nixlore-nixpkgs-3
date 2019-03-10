From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ephemeral: init at 4.2.0
Date: Sun, 10 Mar 2019 16:26:52 +0000
Message-ID: <57246.rc264046981@nixpkgs.nixlore.dev>
In-Reply-To: <57246.patch.9af6e96775c4@nixpkgs.nixlore.dev>
References: <57246@nixpkgs.nixlore.dev> <57246.patch.9af6e96775c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57246#discussion_r264046981
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ephemeral/default.nix b/pkgs/applications/networking/browsers/ephemeral/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    chmod +x meson/post_install.py
> +    patchShebangs meson/post_install.py
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "The always-incognito web browser";
> +    homepage = https://github.com/cassidyjames/ephemeral;
> +    maintainers = with maintainers; [ kjuvi ] ++ pantheon.maintainers;

Does it really makes sense to add all pantheon maintainers to ephermal as well?
Otherwise the PR looks good to me.
