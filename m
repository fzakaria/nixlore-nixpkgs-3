From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: Use alternative interpreters in multilib envs
Date: Thu, 06 Dec 2018 02:11:27 +0000
Message-ID: <51588.rc239307349@nixpkgs.nixlore.dev>
In-Reply-To: <51588.patch.d020c6290bfb@nixpkgs.nixlore.dev>
References: <51588@nixpkgs.nixlore.dev> <51588.patch.d020c6290bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51588#discussion_r239307349
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -19,6 +19,11 @@ isExecutable() {
>          | grep -q '^ *Type: *EXEC\>\|^ *INTERP\>'
>  }
>  
> +getElfClass() {
> +    LANG=C readelf -h "$1" 2> /dev/null \
> +        | grep '^ *Class:' | tr -s ' ' | cut -d ' ' -f 3
> +}

I'd rather avoid adding another call to `readelf`, because we already have `getSoArch` (which we could probably rename to `getElfArch` if it's not used outside of here), which also is way more specific about the architecture (like, eg. if you're on ARM).
