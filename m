From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newlib is missing hardware floating support
Date: Wed, 28 Nov 2018 22:16:17 +0000
Message-ID: <51184.c442625891@nixpkgs.nixlore.dev>
In-Reply-To: <51184@nixpkgs.nixlore.dev>
References: <51184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51184#issuecomment-442625891
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
--- a/config.sub
+++ b/config.sub
@@ -1507,6 +1507,8 @@ case $os in
                ;;
        none)
                ;;
+       none-eabi | none-eabihf | none-gnueabi | none-gnueabihf)
+               ;;
        *-eabi)
                ;;
        *)
```
makes GNU Config a bit more flexible. But the long term politics of reconciling the LLVM and GNU approach is still needed.
