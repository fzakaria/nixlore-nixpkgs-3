From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sun, 17 Sep 2017 16:01:11 +0000
Message-ID: <27340.rc139314171@nixpkgs.nixlore.dev>
In-Reply-To: <27340.rc139310975@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev> <27340.rc139310975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#discussion_r139314171
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -40,7 +89,14 @@ in
>  
>      services.rpcbind.enable = true;
>  
> +    environment.etc = mkIf (cfg.tlsSettings != null) {
> +      "ssl/glusterfs.pem".source = cfg.tlsSettings.tlsPem;
> +      "ssl/glusterfs.key".source = cfg.tlsSettings.tlsKey;
> +      "ssl/glusterfs.ca".source = cfg.tlsSettings.caCert;

On my machine it just creates the files end up in the nix store :(

```
lrwxrwxrwx 1 root root 28 Sep 17 17:33 glusterfs.ca -> /etc/static/ssl/glusterfs.ca
lrwxrwxrwx 1 root root 29 Sep 17 17:33 glusterfs.key -> /etc/static/ssl/glusterfs.key
lrwxrwxrwx 1 root root 29 Sep 17 17:33 glusterfs.pem -> /etc/static/ssl/glusterfs.pem
```

where:

```
lrwxrwxrwx 1 root root 50 Jan  1  1970 glusterfs.ca -> /nix/store/n9h1w46qjcbsrqpr38i7n6vdqb8cfj16-ca.pem
lrwxrwxrwx 1 root root 61 Jan  1  1970 glusterfs.key -> /nix/store/8skzrsdyx46kjzpz8m5kvj6y9x4qhqyy-cleopatra-key.pem
lrwxrwxrwx 1 root root 57 Jan  1  1970 glusterfs.pem -> /nix/store/54y38wlzipf142mxzki2qh3sz4hp4zxz-cleopatra.pem
```

I'm not sure how to do this properly?
