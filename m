From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdImage: add option to enable bzip2 compression
Date: Mon, 30 Sep 2019 18:54:43 +0000
Message-ID: <69865.r295182092@nixpkgs.nixlore.dev>
In-Reply-To: <69865@nixpkgs.nixlore.dev>
References: <69865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69865#pullrequestreview-295182092
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution! Good execution, minor things:

I think we may as well default to compressing the image. The existing images are already close to hitting the limits.

Without compression:
```
-r--r--r-- 1 root root 2.0G Jan  1  1970 nixos-sd-image-20.03pre56789.gfedcba-aarch64-linux.img
```

With compression:
```
-r--r--r-- 1 root root 552M Jan  1  1970 nixos-sd-image-20.03pre56789.gfedcba-aarch64-linux.img.bz2
```

This will not only give us some headroom, this may also reduce the download time. I say "may" since I figure there may be compression going on when you download it already, I'm not sure.

In addition, always compressing will make it less confusing to provide instructions. Instead of "uncompress if it's compress", you could easily have the instructions be `bzcat *.img.bz2 | dd of=$device`. This will also reduce space consumption for end-users; at the cost of some CPU computations.

Finally, I figure that since we're changing the images to always compress, a simple release note addition would be warranted here. Just something stating that the sd images are now compressed.

Thanks!

##### Tasks

A recap:

 * [ ] Always compress by default
 * [ ] Release note stating we always compress by default
