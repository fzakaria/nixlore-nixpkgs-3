From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sha1collisiondetection: init -> unstable-2017-02-21
Date: Fri, 24 Feb 2017 21:10:22 +0000
Message-ID: <23114.rc103033758@nixpkgs.nixlore.dev>
In-Reply-To: <23114.rc102987527@nixpkgs.nixlore.dev>
References: <23114@nixpkgs.nixlore.dev> <23114.rc102987527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23114#discussion_r103033758
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sha1collisiondetection/default.nix b/pkgs/tools/security/sha1collisiondetection/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Library and command line tool to detect SHA-1 collision";
> +    longDescription = ''
> +      This library and command line tool were designed as near drop-in
> +      replacements for common SHA-1 libraries and sha1sum. They will
> +      compute the SHA-1 hash of any given file and additionally will
> +      detect cryptanalytic collision attacks against SHA-1 present in
> +      each file. It is very fast and takes less than twice the amount

@edolstra: The description is from the author (Marc Stevens from CWI) himself. The cool trick the tools perform is counter-cryptanalytics. Imagine some tarball with source code which is crafted specifically to perform an attack, and injected through a man in the middle attack. How nix plans to deal with the source file once it has passed the test (say: configure, make, make install) is fully transparent, and (if the MitM works) it would be possible to  have attacker controlled code to end up in a running system. 

Manipulating the sha1 hash value of the fake source object is after all now quite realistic (as per the paper) and would result in its sha1 hash value to be the same as the original object (a "cryptanalytic collision attack"). However, and fortunate for us, that procedure leaves traces. With these tools those traces show up like on an x-ray: _each file_ is checked for _cryptanalytic collision attacks_ after the regular hash is computed. But instead of making it a separate tool, this does something even smarter: it replaces the original tool with a 'secure' version. So it does exactly what the original sha1sum does, but then proceeds to a second stage checking the countercryptanalytic indicators. If an attack (i.e. a manipulated sha1 hash) is found, rather than crying foul it will just return an alternative hash - making the attacked process reject the manipulated file. Which is why the hash was calculated, making it behave as users would expect.
