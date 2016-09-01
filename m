From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Thu, 01 Sep 2016 16:59:45 +0000
Message-ID: <18194.c244143472@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-244143472
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency chain is:
- ansible2
- pycrypto
- cryptography
- hypothesis1
- django

The real question is: Is really gdal unavailable for darwin ? The platform tag comes from 0d6228fa which is the commit that introduced gdal (dated of 2010).

I do not have a darwin box to give it a thy. @elasticdog if you do have one, could you try to mark darwin as an accepted platform and try to build it all ?
