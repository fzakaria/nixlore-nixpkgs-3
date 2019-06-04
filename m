From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] thanos: init at 0.6.0 & NixOS module
Date: Tue, 04 Jun 2019 14:56:55 +0000
Message-ID: <60500.rc290341871@nixpkgs.nixlore.dev>
In-Reply-To: <60500.patch.0a59be7136db@nixpkgs.nixlore.dev>
References: <60500@nixpkgs.nixlore.dev> <60500.patch.0a59be7136db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60500#discussion_r290341871
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/thanos/default.nix b/pkgs/servers/monitoring/thanos/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +       -X ${t}.Branch=unknown
> +       -X ${t}.BuildUser=nix@nixpkgs
> +       -X ${t}.BuildDate=unknown
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Highly available Prometheus setup with long term storage capabilities";
> +    homepage = https://github.com/improbable-eng/thanos;

```suggestion
    homepage = "https://github.com/improbable-eng/thanos";
```

https://github.com/NixOS/rfcs/pull/45
