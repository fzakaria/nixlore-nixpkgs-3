From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: Add `sanitizeDerivationName` function
Date: Sun, 29 Mar 2020 18:30:41 +0000
Message-ID: <83241.rc399835217@nixpkgs.nixlore.dev>
In-Reply-To: <83241.patch.4b206ac83ba2@nixpkgs.nixlore.dev>
References: <83241@nixpkgs.nixlore.dev> <83241.patch.4b206ac83ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83241#discussion_r399835217
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -478,4 +495,29 @@ runTests {
> [...]
> +
> +  testSanitizeDerivationNameTooLong = testSanitizeDerivationName {
> +    name = "This string is loooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooong";
> +    expected = "loooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooong";
> +  };
> +
> +  testSanitizeDerivationNameTooLongWithInvalid = testSanitizeDerivationName {
> +    name = "&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&";

If you construct this by taking the longest valid name and adding an invalid char, you can test whether trimming and filtering happen in the right order. (this would be easy to tell from the impl if it wasn't for `lib.pipe`, but that's not the point)
