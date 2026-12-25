From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gcr-ssh-agent: add assertion for yubikey-agent
Date: Fri, 25 Dec 2026 17:41:21 +0000
Message-ID: <605458.rc5056344233@nixpkgs.nixlore.dev>
In-Reply-To: <605458.rc5046263050@nixpkgs.nixlore.dev>
References: <605458@nixpkgs.nixlore.dev> <605458.rc5046263050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605458#discussion_r5056344233
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -33,12 +35,20 @@ in
> [...]
> +        message = ''
> +          `${sshOpts.startAgent}' (defined in ${lib.showFiles sshOpts.startAgent.files}) and `${opts.enable}' (defined in ${lib.showFiles opts.enable.files}) cannot both be enabled at the same time.
> +          These options conflict because only one SSH agent can be installed at a time.'';
> +      }
> +      {
> +        assertion = !yubikeyAgentCfg.enable;
> +        message = ''
> +          `yubikey-agent` (defined in ${lib.showFiles yubikeyAgentOpts.enable.files}) and `gcr-ssh-agent` (defined in ${lib.showFiles opts.enable.files}) cannot both be enabled at the same time.

Done
