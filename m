From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: enable jack
Date: Sat, 07 Dec 2019 11:47:58 +0000
Message-ID: <74331.c562844277@nixpkgs.nixlore.dev>
In-Reply-To: <74331@nixpkgs.nixlore.dev>
References: <74331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74331#issuecomment-562844277
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the closure size change here? :)

I'm not sure I'm doing this correctly, but:
```shell
$ git checkout master
$ nix-build . -A ffmpeg-full
<...>
$ nix path-info -S ./result/ > before.size
$ git checkout ffmpeg-full-jack
$ nix-build . -A ffmpeg-full
<...>
$ nix path-info -S ./result/ > after.size
$ cat before.size after.size
/nix/store/c2648r8m4wjpzmcjiw9h437xmmg9xxsq-ffmpeg-full-4.2.1     509254536
/nix/store/cs0vxd2i861dc1iw0s370rgxc9sm8l3d-ffmpeg-full-4.2.1     509864336
$ echo $((509864336 - 509254536))
609800
```
