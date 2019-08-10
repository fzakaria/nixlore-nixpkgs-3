From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.simplefix: init at 1.0.12
Date: Sat, 10 Aug 2019 20:46:29 +0000
Message-ID: <66395.c520178521@nixpkgs.nixlore.dev>
In-Reply-To: <66395@nixpkgs.nixlore.dev>
References: <66395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66395#issuecomment-520178521
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the tests get executed by this package as it is. To get them to work you've got to change the src to the github archive (which includes the tests):

```
  src = fetchFromGitHub {
    repo = "simplefix";
    owner = "da4089";
    rev = "v${version}";
    sha256 = "0pnyqxpki1ija0kha7axi6irgiifcz4w77libagkv46b1z11cc4r";
  };
```

and add

```
  checkPhase = ''
    cd test
    ${python.interpreter} -m unittest all
  '';
```

Given this, this succeeds for me finding 104 tests on macos 10.13.
