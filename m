From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feed2mail: init at 2020-03-10
Date: Mon, 18 Jan 2021 00:09:19 +0000
Message-ID: <82268.rc559260940@nixpkgs.nixlore.dev>
In-Reply-To: <82268.patch.e2d1890b08f6@nixpkgs.nixlore.dev>
References: <82268@nixpkgs.nixlore.dev> <82268.patch.e2d1890b08f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82268#discussion_r559260940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/feed2mail/default.nix b/pkgs/tools/misc/feed2mail/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    # hackedy hack
> +    echo "#!/usr/bin/env python" | cat - feed2mail.py > $out/bin/feed2mail.py
> +    ln -s ${configFile} $out/bin/config.py
> +
> +    chmod +x $out/bin/feed2mail.py
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
