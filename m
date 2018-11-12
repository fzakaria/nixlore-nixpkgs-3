From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libredirect: Add support for Darwin
Date: Mon, 12 Nov 2018 18:02:14 +0000
Message-ID: <50246.c437975038@nixpkgs.nixlore.dev>
In-Reply-To: <50246@nixpkgs.nixlore.dev>
References: <50246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50246#issuecomment-437975038
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `install_name` is wrong so the library won't be usable without patching stuff afterwards, on darwin something like this is needed to set it properly.

```
$CC ... -Wl,-install_name,$out/lib/libredirect$shlibext
```
