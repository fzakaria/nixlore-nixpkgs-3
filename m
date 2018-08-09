From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Thu, 09 Aug 2018 14:53:58 +0000
Message-ID: <40399.rc208961387@nixpkgs.nixlore.dev>
In-Reply-To: <40399.patch.5b748bd8fa51@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev> <40399.patch.5b748bd8fa51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#discussion_r208961387
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
> @@ -0,0 +1,205 @@
> [...]
> +      datadog-agent = makeService {
> +        description = "Datadog agent monitor";
> +        preStart = ''
> +          chown -R datadog: /etc/datadog-agent
> +          rm -f /etc/datadog-agent/auth_token
> +        '';
> +        script = ''
> +          export DD_API_KEY=$(head -n1 ${cfg.apiKeyFile})

`head -n 1` is POSIX correct. `head -n1` is not (it just happens to work).
