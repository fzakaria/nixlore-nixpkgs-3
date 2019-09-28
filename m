From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hasmail: init at 2019-08-24
Date: Sat, 28 Sep 2019 20:33:29 +0000
Message-ID: <69866.rc329325985@nixpkgs.nixlore.dev>
In-Reply-To: <69866.patch.fb6dd16789f7@nixpkgs.nixlore.dev>
References: <69866@nixpkgs.nixlore.dev> <69866.patch.fb6dd16789f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69866#discussion_r329325985
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/hasmail/default.nix b/pkgs/applications/networking/mailreaders/hasmail/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +buildGoModule rec {
> +  pname = "hasmail";
> +  version = "2019-08-24";
> +  name = "${pname}-${version}-unstable";
> +
> +  src = fetchFromGitHub {
> +    owner = "jonhoo";
> +    repo = "hasmail";

```suggestion
    repo = pname;
```
