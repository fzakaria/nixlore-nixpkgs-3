From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persepolis: init at 3.1.0
Date: Sun, 24 Mar 2019 11:55:51 +0000
Message-ID: <58051.rc268430168@nixpkgs.nixlore.dev>
In-Reply-To: <58051.rc268415128@nixpkgs.nixlore.dev>
References: <58051@nixpkgs.nixlore.dev> <58051.rc268415128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58051#discussion_r268430168
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +  # see: https://github.com/persepolisdm/persepolis/blob/3.1.0/setup.py#L130
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [
> +    aria
> +    libnotify

Yes, but also including `wrapProgram $out/bin/persepolis --prefix PATH : "${lib.makeBinPath [aria libnotify ]}"`, assuming `persepolis` is the only binary.
