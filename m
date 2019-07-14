From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.simple-salesforce: init at 0.74.3
Date: Sun, 14 Jul 2019 10:47:52 +0000
Message-ID: <64574.c511192184@nixpkgs.nixlore.dev>
In-Reply-To: <64574@nixpkgs.nixlore.dev>
References: <64574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64574#issuecomment-511192184
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get the tests passing on py27, you need to add `mock` to the `checkInputs` and also:

```
  postPatch = ''
    substituteInPlace setup.py --replace "mock==1.0.1" "mock"
  '';
```
