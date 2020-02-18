From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Twitch-Chat-Downloader: init with dependencies
Date: Tue, 18 Feb 2020 01:28:09 +0000
Message-ID: <71166.rc380416248@nixpkgs.nixlore.dev>
In-Reply-To: <71166.patch.a1d215635084@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev> <71166.patch.a1d215635084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166#discussion_r380416248
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twitch-python/default.nix b/pkgs/development/python-modules/twitch-python/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, requests
> +, responses
> +, rx
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "twitch-python";
> +  version = "0.0.17";

```suggestion
  version = "0.0.17";
  disabled = pythonOlder "3.6";
```
