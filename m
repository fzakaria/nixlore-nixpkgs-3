From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.0rc4 -> 0.9.0.post1
Date: Wed, 16 Nov 2016 22:44:52 +0000
Message-ID: <19759.rc88349000@nixpkgs.nixlore.dev>
In-Reply-To: <19759@nixpkgs.nixlore.dev>
References: <19759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19759#discussion_r88349000
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot-master/default.nix b/nixos/modules/services/continuous-integration/buildbot-master/default.nix
> @@ -0,0 +1,243 @@
> [...]
> +        default = "9989";
> +        type = types.str;
> +        description = "Buildbot Worker Port.";
> +      };
> +
> +      changeSource = mkOption {
> +        default = " \\
> +          \"changes.GitPoller('git://github.com/buildbot/pyflakes.git', workdir='gitpoller-workdir', branch='master', pollinterval=300)\" \\

These defaults seem more appropriate for `example`, than `default`. `example` just shows up in the documentation as possible values, whereas `default` will actually get set if you don't set some other value for it. Given that most people probably don't need to monitor the pyflakes repo, it makes more sense to me for the config to complain that this hasn't been set than to default to looking somewhere many users might not want to look.
