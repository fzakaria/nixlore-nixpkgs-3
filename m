From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tigervnc references /usr/bin/ssh for launching tunnel
Date: Wed, 06 Sep 2017 06:47:06 +0000
Message-ID: <29003.c327391054@nixpkgs.nixlore.dev>
In-Reply-To: <29003@nixpkgs.nixlore.dev>
References: <29003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29003#issuecomment-327391054
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jasom import `openssh` and try the following:

``` nix
postPatch = ''
  substituteInPlace vncviewer/vncviewer.cxx \
   --replace '"/usr/bin/ssh' '"${openssh}/bin/ssh'
''
```
