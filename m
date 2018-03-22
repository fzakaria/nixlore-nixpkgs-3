From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spideroak-7.0.1 no longer builds
Date: Thu, 22 Mar 2018 22:44:51 +0000
Message-ID: <37629.c375481872@nixpkgs.nixlore.dev>
In-Reply-To: <37629@nixpkgs.nixlore.dev>
References: <37629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37629#issuecomment-375481872
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did notice this:

```
$ wget -S --spider https://spideroak.com/release/spideroak/slack_tar_x64
...
  Content-Disposition: attachment; filename=SpiderOakONE-7.1.0-slack_tar_x64.tgz
```

So at least it's possible to figure out what version is being returned. It's also possible to supply GET parameters at the end of the URL that are ignored, so it's possible to have unique URLs for different versions. However, it's not possible to stop the content of those URLs from changing their hashes, and it's not possible to retrieve previous versions once a new one has been released.
