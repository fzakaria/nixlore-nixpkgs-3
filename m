From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-iso9660-image: produce stable GPT disk GUID
Date: Mon, 25 Nov 2019 18:26:09 +0000
Message-ID: <74174.rc350348291@nixpkgs.nixlore.dev>
In-Reply-To: <74174.patch.be006eab1f3d@nixpkgs.nixlore.dev>
References: <74174@nixpkgs.nixlore.dev> <74174.patch.be006eab1f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74174#discussion_r350348291
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-iso9660-image.sh b/nixos/lib/make-iso9660-image.sh
> @@ -100,6 +100,7 @@ done
>  mkdir -p $out/iso
>  
>  xorriso="xorriso
> + -boot_image any gpt_disk_guid=`uuid -v 5 daed2280-b91e-42c0-aed6-82c825ca41f3 $out | tr -d -`

`$()` substitution is generally preferred:

```suggestion
 -boot_image any gpt_disk_guid=$(uuid -v 5 daed2280-b91e-42c0-aed6-82c825ca41f3 $out | tr -d -)
```
