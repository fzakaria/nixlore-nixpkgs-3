From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init at 0.10.1
Date: Sat, 17 Aug 2019 00:15:55 +0000
Message-ID: <66730.c522186622@nixpkgs.nixlore.dev>
In-Reply-To: <66730@nixpkgs.nixlore.dev>
References: <66730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66730#issuecomment-522186622
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for macos is simple enough, just needs a couple of extra `buildInputs`:

```
  ++ stdenv.lib.optional stdenv.isDarwin [ libiconv darwin.apple_sdk.frameworks.Security ]
```
