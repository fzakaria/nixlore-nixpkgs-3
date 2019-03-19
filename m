From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olive-editor: init at 0.0.1
Date: Tue, 19 Mar 2019 20:31:08 +0000
Message-ID: <57867.rc267083798@nixpkgs.nixlore.dev>
In-Reply-To: <57867.rc267081331@nixpkgs.nixlore.dev>
References: <57867@nixpkgs.nixlore.dev> <57867.rc267081331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57867#discussion_r267083798
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Professional open-source NLE video editor";
> +    homepage = "https://www.olivevideoeditor.org/";
> +    downloadPage = "https://www.olivevideoeditor.org/download.php";
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.balsoft ];
> +    platforms = platforms.linux;

Regarding mac os support, you may need to condition what buildInputs, etc are added per platform.

`stdenv.lib.optionals stdenv.isDarwin` or `stdenv.isLinux` for linux would be useful
> stdenv.lib.optionals
> https://github.com/NixOS/nixpkgs/blob/master/lib/lists.nix#L243

Also here are the [libs for darwin](https://github.com/olive-editor/olive/blob/54c03efd5481fb596f7d0ecca3badab6376fe16e/olive.pro#L332)
