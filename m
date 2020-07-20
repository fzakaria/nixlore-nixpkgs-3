From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-iso9660-image: produce stable GPT disk GUID
Date: Mon, 20 Jul 2020 09:13:43 +0000
Message-ID: <74174.rc457206822@nixpkgs.nixlore.dev>
In-Reply-To: <74174.rc456921018@nixpkgs.nixlore.dev>
References: <74174@nixpkgs.nixlore.dev> <74174.rc456921018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74174#discussion_r457206822
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-iso9660-image.sh b/nixos/lib/make-iso9660-image.sh
> @@ -100,6 +100,7 @@ done
>  mkdir -p $out/iso
>  
>  xorriso="xorriso
> + -boot_image any gpt_disk_guid=$(uuid -v 5 daed2280-b91e-42c0-aed6-82c825ca41f3 $out | tr -d -)

It is an arbitrary constant.

Version-3 and Version-5 UUID's are derived from the combination of a value ($out) and a namespace (this random constant).

The reasoning behind having a namespace is so that 2 independent applications generating a UUID for the same value will generate different UUID's (though the chance of that being a problem seems pretty slim in this particular case).

I'll add a comment.
