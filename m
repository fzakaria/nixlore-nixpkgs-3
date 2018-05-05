From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: add git to chroot so it is usable by platformio command
Date: Sat, 05 May 2018 14:07:17 +0000
Message-ID: <39998.c386808114@nixpkgs.nixlore.dev>
In-Reply-To: <39998@nixpkgs.nixlore.dev>
References: <39998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39998#issuecomment-386808114
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda i did after the correction a simple way would be to make a new project 
```
mkdir testgit
cd testgit
pio init
```
and then add
```
[env:stable]
platform = https://github.com/platformio/platform-riscv.git
framework = freedom-e-sdk
board = freedom-e300-hifive1
```

to your platformio.ini and then
```
pio run
```
which will fetch down the build environment
