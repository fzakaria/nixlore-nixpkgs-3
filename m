From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: add pillow dependency
Date: Tue, 05 Feb 2019 20:34:29 +0000
Message-ID: <55270.c460793032@nixpkgs.nixlore.dev>
In-Reply-To: <55270@nixpkgs.nixlore.dev>
References: <55270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55270#issuecomment-460793032
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you have only `set preview_images true` but not `set preview_images_method kitty`?
In that case, ranger uses `w3m`, that works for me too (more or less, some images are not properly displayed)
If you want to use kitty directly to preview the images, pillow is required:
https://github.com/ranger/ranger/blob/ffee23a4d92a6f71cd62a6c763b13163e1bfae4a/doc/ranger.pod#kitty

On my tests, kitty does a better job that w3m
