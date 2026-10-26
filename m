From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Mon, 26 Oct 2026 08:11:17 +0000
Message-ID: <566470.rc4375115026@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4368400602@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4368400602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4375115026
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026081117.4JtKOrWE6rMPq2ACKgYnJ237WPFfW0llL9YqQfbtTwA@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,80 @@
> [...]
> +        User = cfg.user;
> +        WorkingDirectory = "~";
> +        ExecStart = "${lib.getExe' cfg.package "t3"} serve --host ${utils.escapeSystemdExecArg cfg.host} --port ${toString cfg.port}";
> +        LogFilterPatterns = [
> +          "~^Token: "
> +          "~^Pairing URL: "
> +          "~[█▀▄]"
> +        ];

i’m (kinda) open to removing the filter to match upstream, but the five minute expiry only limits redemption. exchanging the token creates a separate session with a longer lifetime. keeping it out of the journal therefore still provides some protection where log readers aren’t authorized to act as the service user.

either way, i think making `cfg.package.` available and documenting t3 auth pairing create as the configured user remains worthwhile, since users will also need to pair after the startup token expires. the test should exercise that documented command through PATH
