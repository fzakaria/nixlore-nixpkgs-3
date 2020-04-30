From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Thu, 30 Apr 2020 11:29:30 +0000
Message-ID: <82920.rc417942027@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc417931648@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc417931648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r417942027
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,362 @@
> [...]
> +      ) > $out
> +    '');
> +
> +  # Essential config - it's probably not good to have these as option default because
> +  # types.attrs doesn't do merging. Let's merge explicitly, can still be overriden if
> +  # user desires.
> +  defaultCfg = {
> +    hosts = {

Bridge is deprecated, see above. Focus is [focus.$domain by default](https://github.com/jitsi/jitsi-meet/blob/d632b6e13ecbaf0fa0cfcba661e723ceee7f144c/config.js#L23) but I guess it won't hurt to be explicit here.
