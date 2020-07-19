From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-iso9660-image: produce stable GPT disk GUID
Date: Sun, 19 Jul 2020 15:18:43 +0000
Message-ID: <74174.rc456921018@nixpkgs.nixlore.dev>
In-Reply-To: <74174.patch.be006eab1f3d@nixpkgs.nixlore.dev>
References: <74174@nixpkgs.nixlore.dev> <74174.patch.be006eab1f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74174#discussion_r456921018
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-iso9660-image.sh b/nixos/lib/make-iso9660-image.sh
> @@ -100,6 +100,7 @@ done
>  mkdir -p $out/iso
>  
>  xorriso="xorriso
> + -boot_image any gpt_disk_guid=$(uuid -v 5 daed2280-b91e-42c0-aed6-82c825ca41f3 $out | tr -d -)

Where does the `daed2280-b91e-42c0-aed6-82c825ca41f3` come from? Is it chosen arbitrarily? How does it influence the result and how does it work together with `$out`?

I think a comment explaining why we fix the guid and why we chose the parameters like this would be good. Then this should be good to go. You seem to have done sufficient testing.
