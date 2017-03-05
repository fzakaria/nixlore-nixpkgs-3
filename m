From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photivo: fix build with lensfun >= 0.3
Date: Sun, 05 Mar 2017 23:02:25 +0000
Message-ID: <23499.c284270887@nixpkgs.nixlore.dev>
In-Reply-To: <23499@nixpkgs.nixlore.dev>
References: <23499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23499#issuecomment-284270887
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this might be caused by git modifying the patche's line endings:

```
% curl 'https://www.linuxquestions.org/questions/attachment.php?attachmentid=17287&d=1420577220' > /tmp/foo
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2918  100  2918    0     0   4148      0 --:--:-- --:--:-- --:--:--  4144
moritz@moritz-x260 ~/dev/nixpkgs (git)-[master] % file /tmp/foo
/tmp/foo: unified diff output, ASCII text, with CRLF, LF line terminators
```

```
% file pkgs/applications/graphics/photivo/lensfun-0.3.patch
pkgs/applications/graphics/photivo/lensfun-0.3.patch: unified diff output, ASCII text
```

I'm not sure how to disable this behavior in git though.
