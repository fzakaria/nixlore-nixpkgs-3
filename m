From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mark broken master
Date: Fri, 17 Apr 2020 05:55:07 +0000
Message-ID: <85417.rc410006790@nixpkgs.nixlore.dev>
In-Reply-To: <85417.patch.71f0413cf430@nixpkgs.nixlore.dev>
References: <85417@nixpkgs.nixlore.dev> <85417.patch.71f0413cf430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85417#discussion_r410006790
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mitmproxy/default.nix b/pkgs/tools/networking/mitmproxy/default.nix
> @@ -79,5 +79,6 @@ buildPythonPackage rec {
>      homepage    = "https://mitmproxy.org/";
>      license     = licenses.mit;
>      maintainers = with maintainers; [ fpletz kamilchm ];
> +    broken = true;

mitmproxy is not at fault for the failure of its `TestMasterSecretLogger.test_log` on release-20.03. It does not fail [on master](https://hydra.nixos.org/jobset/nixpkgs/trunk/jobs-tab?filter=mitmproxy), yet there is no difference between mitmproxy definitions between release-20.03 and master.
