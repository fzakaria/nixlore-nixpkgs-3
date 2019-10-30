From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bslizr: init at 1.2.0
Date: Wed, 30 Oct 2019 07:12:33 +0000
Message-ID: <72256.rc340456720@nixpkgs.nixlore.dev>
In-Reply-To: <72256.patch.0b7c7a6c40e4@nixpkgs.nixlore.dev>
References: <72256@nixpkgs.nixlore.dev> <72256.patch.0b7c7a6c40e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72256#discussion_r340456720
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bslizr/default.nix b/pkgs/applications/audio/bslizr/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/sjaehn/BSlizr;
> +    description = "Sequenced audio slicing effect LV2 plugin (step sequencer effect)";
> +    maintainers = [ maintainers.magnetophon ];
> +    license = licenses.gpl3;

please add platforms entry:
```
platforms = platforms.linux;
```
besides that, LGTM
