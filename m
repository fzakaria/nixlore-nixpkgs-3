From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] folly: support macOS
Date: Tue, 07 May 2019 15:14:16 +0000
Message-ID: <59846.rc281682565@nixpkgs.nixlore.dev>
In-Reply-To: <59846.patch.dda658d24f9d@nixpkgs.nixlore.dev>
References: <59846@nixpkgs.nixlore.dev> <59846.patch.dda658d24f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59846#discussion_r281682565
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/folly/darwin-printf-test.patch b/pkgs/development/libraries/folly/darwin-printf-test.patch
> @@ -0,0 +1,14 @@
> +--- a/folly/logging/test/PrintfTest.cpp
> ++++ b/folly/logging/test/PrintfTest.cpp
> +@@ -163,9 +163,11 @@ TEST(PrintfTest, printfStyleMacros) {
> +   // Errors attempting to format the message should not throw
> +   FB_LOGC(footest1234, ERR, "width overflow: %999999999999999999999d", 5);
> +   ASSERT_EQ(1, messages.size());
> ++#if 0

Should we just disable PrintfTest?
