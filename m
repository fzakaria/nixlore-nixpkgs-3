From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python script packaged with (python3.withPackages ...) as build input not working on Darwin (shebang issue?)
Date: Thu, 25 Jul 2019 11:03:42 +0000
Message-ID: <65351.c515000670@nixpkgs.nixlore.dev>
In-Reply-To: <65351@nixpkgs.nixlore.dev>
References: <65351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65351#issuecomment-515000670
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nothing was changed in the Python infra that could have caused this so I think it's Darwin.

Yes, everything works as expected on NixOS.


> if you used `echo "#!/usr/bin/env python" >> $out/bin/py-test` does it still fail?

Yes, that shebang is (correctly) replaced by
```
#!/nix/store/jhbikg6nir868g3wfypi7vppn5mbjhp5-python3-3.7.4-env/bin/python
```


> Possibly related article as to why this works on linux here https://lwn.net/Articles/779997/

I do not think we exceed the character limit on Linux. The shebang is 74 characters long. Neither should this exceed the character limit on Darwin?
