From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UT2004 is limited to i686
Date: Fri, 02 Sep 2016 11:08:44 +0000
Message-ID: <18213.c244347641@nixpkgs.nixlore.dev>
In-Reply-To: <18213@nixpkgs.nixlore.dev>
References: <18213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18213#issuecomment-244347641
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or the expression could be fixed to transparently install the 32-bit version. Like this does (I think):

```
 4670   gcc-arm-embedded-4_7 = callPackage_i686 ../development/compilers/gcc-arm-embedded {
 4671     version = "4.7-2013q3-20130916";
 4672     releaseType = "update";
 4673     sha256 = "1bd9bi9q80xn2rpy0rn1vvj70rh15kb7dmah0qs4q2rv78fqj40d";
 4674   };
```
