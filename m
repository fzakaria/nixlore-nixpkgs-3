From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] opensmtpd: mark as insecure due to CVE-2020-8794 / #80978
Date: Tue, 17 Mar 2020 05:45:16 +0000
Message-ID: <82765.rc393455853@nixpkgs.nixlore.dev>
In-Reply-To: <82765.patch.746155e09117@nixpkgs.nixlore.dev>
References: <82765@nixpkgs.nixlore.dev> <82765.patch.746155e09117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82765#discussion_r393455853
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/opensmtpd/default.nix b/pkgs/servers/mail/opensmtpd/default.nix
> @@ -65,6 +65,7 @@ stdenv.mkDerivation rec {
>      license = licenses.isc;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ rickynils obadz ekleog ];
> +    knownVulnerabilities = [ "CVE-2020-8794 / NixOS PR #80978 has not been backported. Upgrade to NixOS 20.03." ];

```suggestion
    knownVulnerabilities = [ "CVE-2020-8794" ];
```

I don’t think knownVulnerabilities is used for giving advice, and it definitely can’t recommend people upgrade to a pre-release NixOS release.
