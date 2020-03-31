From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Tue, 31 Mar 2020 18:44:08 +0000
Message-ID: <61253.c606804143@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-606804143
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of
```
        python3 = super.python3.override {
          packageOverrides = self.pythonOverrides;
        };
```
write something like
```
        python3 = super.python3.override {
          self = python3;
          packageOverrides = self.pythonOverrides;
        };
```
