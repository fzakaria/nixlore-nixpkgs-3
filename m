From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ES_JVM_OPTIONS is ignored with Elasticsearch 6
Date: Thu, 15 Mar 2018 13:56:09 +0000
Message-ID: <37102.c373383857@nixpkgs.nixlore.dev>
In-Reply-To: <37102@nixpkgs.nixlore.dev>
References: <37102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37102#issuecomment-373383857
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk another question: In https://github.com/NixOS/nixpkgs/commit/3230645c5a6572697f23b4a89c43003774adac09#diff-2d12e9f116784c475c19d55f07fee064L8
```diff

   es5 = builtins.compareVersions (builtins.parseDrvName cfg.package.name).version "5" >= 0;
+  es6 = builtins.compareVersions (builtins.parseDrvName cfg.package.name).version "6" >= 0;
```
did you intend that for ES 6, both `es5 = true` and `es6 = true`? Because that is what happening.

So if in the current configs it says `if es5 ...`, that also applies to `es5`.

~Also, it's not clear to me what `else` branches like [this one](https://github.com/NixOS/nixpkgs/blob/3230645c5a6572697f23b4a89c43003774adac09/nixos/modules/services/search/elasticsearch.nix#L113) are for; are they for versions of Elasticsearch < 5?~ [Yes, that part is for ES < 5.](https://github.com/NixOS/nixpkgs/commit/47d038c21d9ba99230d0c2f36a8174e24128258e#diff-2d12e9f116784c475c19d55f07fee064L88)
