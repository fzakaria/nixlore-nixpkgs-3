From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shoko: Specify service user
Date: Fri, 01 Jan 2027 23:52:51 +0000
Message-ID: <610358.rc5119590253@nixpkgs.nixlore.dev>
In-Reply-To: <610358.patch.03423793f3cc@nixpkgs.nixlore.dev>
References: <610358@nixpkgs.nixlore.dev> <610358.patch.03423793f3cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610358#discussion_r5119590253
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101235251.qg129i0DoXryLCOGiSfkV9X5rzycnmBHwDC9WUyRfL8@z>

> diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
> @@ -80,7 +85,7 @@ in
>        serviceConfig = {
>          Type = "simple";
>  
> -        DynamicUser = true;
> +        User = cfg.user;

These options are compatible together, would having a named user be enough for your usecase without removing DynamicUser?
