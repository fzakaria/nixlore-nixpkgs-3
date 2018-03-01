From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rangev3: 2017-01-30 -> 0.3.5, build and run tests
Date: Thu, 01 Mar 2018 22:37:33 +0000
Message-ID: <36192.c369755623@nixpkgs.nixlore.dev>
In-Reply-To: <36192@nixpkgs.nixlore.dev>
References: <36192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36192#issuecomment-369755623
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 failure is because it's not supported:
```
/build/tdesktop/out/Release/../../Telegram/SourceFiles/base/build_config.h:64:2: error: #error Please add support for your architecture in base/build_config.h
 #error Please add support for your architecture in base/build_config.h
```
Darwin also isn't supported but that's indicated by meta so it doesn't try :).
