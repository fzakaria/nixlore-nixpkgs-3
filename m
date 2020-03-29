From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: Add `sanitizeDerivationName` function
Date: Sun, 29 Mar 2020 18:31:39 +0000
Message-ID: <83241.rc399835319@nixpkgs.nixlore.dev>
In-Reply-To: <83241.patch.4b206ac83ba2@nixpkgs.nixlore.dev>
References: <83241@nixpkgs.nixlore.dev> <83241.patch.4b206ac83ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83241#discussion_r399835319
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -478,4 +495,29 @@ runTests {
> [...]
> +  };
> +
> +  testSanitizeDerivationNameAscii = testSanitizeDerivationName {
> +    name = " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~";
> +    expected = "-+--.-0123456789-=-?-ABCDEFGHIJKLMNOPQRSTUVWXYZ-_-abcdefghijklmnopqrstuvwxyz-";
> +  };
> +
> +  testSanitizeDerivationNameTooLong = testSanitizeDerivationName {

This doesn't seem to get trimmed.

```suggestion
  testSanitizeDerivationNameLong = testSanitizeDerivationName {
```

Please also add a test case that is too long.
