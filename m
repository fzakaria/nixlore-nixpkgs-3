From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack blank window
Date: Thu, 06 Apr 2017 18:52:42 +0000
Message-ID: <24685.c292275394@nixpkgs.nixlore.dev>
In-Reply-To: <24685@nixpkgs.nixlore.dev>
References: <24685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24685#issuecomment-292275394
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if node is trying to do FFI. libxkb seems to be linked properly:
```
[@x1:.../store/0rsk3x4jssb12b8r8dyx3djamy1n8qnh-slack-2.5.2]$ find -type f -executable | xargs ldd | grep libxkbfile
	libxkbfile.so.1 => /nix/store/8bbh82g70fqalqghnhl0c3rv9bdf5gyq-libxkbfile-1.0.9/lib/libxkbfile.so.1 (0x00007f2d91fb5000)
```
