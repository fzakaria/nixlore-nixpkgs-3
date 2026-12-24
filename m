From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gcr-ssh-agent: add assertion for yubikey-agent
Date: Thu, 24 Dec 2026 12:36:53 +0000
Message-ID: <605458.rc5046263050@nixpkgs.nixlore.dev>
In-Reply-To: <605458.patch.1026e2e6b119@nixpkgs.nixlore.dev>
References: <605458@nixpkgs.nixlore.dev> <605458.patch.1026e2e6b119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605458#discussion_r5046263050
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224123653.4eTzNZPyvqhfgLpvPQ0PyBpZV21KbUWbixqgSYQs8r4@z>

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

Full option paths (like the assertion above) might be easier to debug for users

```suggestion
          `${yubikeyAgentOpts.enable}' (defined in ${lib.showFiles yubikeyAgentOpts.enable.files}) and `${opts.enable}' (defined in ${lib.showFiles opts.enable.files}) cannot both be enabled at the same time.
```
