From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim-plugins: Added more vim plugins
Date: Sun, 14 Apr 2019 15:26:11 +0000
Message-ID: <56250.rc275161865@nixpkgs.nixlore.dev>
In-Reply-To: <56250.rc275134891@nixpkgs.nixlore.dev>
References: <56250@nixpkgs.nixlore.dev> <56250.rc275134891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56250#discussion_r275161865
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cp ${src} $out/bin/TabNine
> +    chmod +x $out/bin/TabNine
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "TabNine is the all-language autocompleter. It uses machine learning to provide responsive, reliable, and relevant suggestions.";
> +    homepage = https://tabnine.com/;
> +    license = stdenv.lib.licenses.unfreeRedistributable;

That is a good question. I exchanged emails with the author/owner of Tabnine asked him for the URL and sha to include in Nix and told him thats what I am doing and he was very happy I was doing that. Tabnine is free to download though proprietary binary, you get a paid license to unlock pro features. Hence I thought above license was a fit and the fact author helped me  with information I needed and was happy I was adding it the above license was the best fit. If there is a license that is a better fit let me know. 

Another option is I add his EULA as a new license to nix: 

https://tabnine.com/eula

What are your thoughts? What do you prefer me to do with this?
