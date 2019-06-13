From: "ktf" <ktf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `__OSX_AVAILABLE_STARTING` error when building on macOS 10.14
Date: Thu, 13 Jun 2019 21:26:59 +0000
Message-ID: <63046.c501885226@nixpkgs.nixlore.dev>
In-Reply-To: <63046@nixpkgs.nixlore.dev>
References: <63046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63046#issuecomment-501885226
X-GitHub-Login: ktf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More on this. The actual issue seems the inclusion of:

```
pkgs.darwin.apple_sdk.frameworks.AGL
```

(which is done by glew...)
