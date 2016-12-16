From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update scripts for tp_smapi & thunderbird-bin
Date: Fri, 16 Dec 2016 17:21:25 +0000
Message-ID: <21208.rc92850713@nixpkgs.nixlore.dev>
In-Reply-To: <21208.patch.6692b05e6b34@nixpkgs.nixlore.dev>
References: <21208@nixpkgs.nixlore.dev> <21208.patch.6692b05e6b34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21208#discussion_r92850713
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tp_smapi/update.nix b/pkgs/os-specific/linux/tp_smapi/update.nix
> @@ -0,0 +1,23 @@
> [...]
> +latest_tag=`echo $tags | jq -r '.[] | .name' | grep -oP "^tp-smapi/\K.*" | sort --version-sort | tail -1`
> +sha256=`curl -sL "https://github.com/evgeni/tp_smapi/archive/tp-smapi/$latest_tag.tar.gz" | sha256sum | cut -d" " -f1`
> +
> +cat > update.json <<EOF
> +{
> +  "version": "$latest_tag",
> +  "url": "https://github.com/evgeni/tp_smapi/archive/tp-smapi/$latest_tag.tar.gz",
> +  "sha256": "$sha256"

reminds me a little bit of https://github.com/NixOS/nixpkgs/pull/19369 to be honest,
this is probably the wrong place, but maybe we could decide on a safer language in the future, when we scrape websites? Maybe something with a proper html parser and json library? 
I don't actually care which one as long it provide a robust interface. I see some advantages, when we could for example abstract the github release api and some other common websites away.
