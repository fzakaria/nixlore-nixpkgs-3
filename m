From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: error when running tests
Date: Thu, 15 Jun 2017 16:15:03 +0000
Message-ID: <26588.c308791290@nixpkgs.nixlore.dev>
In-Reply-To: <26588@nixpkgs.nixlore.dev>
References: <26588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26588#issuecomment-308791290
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue here is the default test runner. By default we run `python setup.py test` which isn't well defined here it seems. Since you're using `nose` you should likely add 
```nix
checkPhase = ''
  nosetests
'';
```
