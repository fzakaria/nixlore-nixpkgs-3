From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Twitch-Chat-Downloader: init with dependencies
Date: Tue, 18 Feb 2020 01:27:02 +0000
Message-ID: <71166.rc380416060@nixpkgs.nixlore.dev>
In-Reply-To: <71166.patch.97e110915eed@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev> <71166.patch.97e110915eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166#discussion_r380416060
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/twitch-chat-downloader/default.nix b/pkgs/tools/networking/twitch-chat-downloader/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  checkPhase = ''
> +    "$out"/bin/tcd --help >/dev/null
> +  '';
> +
> +  meta = with lib; {
> +    description = "Download chat messages from past broadcasts on Twitch";
> +    license = licenses.mit;
> +    homepage = https://github.com/PetterKraabol/Twitch-Chat-Downloader;

```suggestion
    homepage = "https://github.com/PetterKraabol/Twitch-Chat-Downloader";
```
