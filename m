From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazydocker: init at 0.5
Date: Fri, 05 Jul 2019 07:30:01 +0000
Message-ID: <64320.rc300569266@nixpkgs.nixlore.dev>
In-Reply-To: <64320.rc300520512@nixpkgs.nixlore.dev>
References: <64320@nixpkgs.nixlore.dev> <64320.rc300520512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64320#discussion_r300569266
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lazydocker/default.nix b/pkgs/tools/misc/lazydocker/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple terminal UI for both docker and docker-compose";
> +    homepage = https://github.com/jesseduffield/lazydocker;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ das-g ];
> +    platforms = platforms.linux ++ platforms.darwin;

The [NixPkgs manual says](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes):
> If no platform is specified, the package does not have prebuilt binaries.

That doesn't sound like what we want here.

Also, the [Sample template for a new package review](https://nixos.org/nixpkgs/manual/#reviewing-contributions-sample-new-package) seems to imply that `meta.platforms` _should_ be set:

> ```
> ##### Reviewed points
> 
> - [ ] ...
> - [ ] `meta.platforms` is set
> - [ ] ...
> ```

(Interestingly, this doesn't seem to be reflected by [CONTRIBUTING.md > Submitting changes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes).)

Should this maybe be set to `platforms.all;`?
