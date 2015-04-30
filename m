From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brother MFC7860DW cups lpr wrapper drivers.
Date: Thu, 30 Apr 2015 12:20:42 +0000
Message-ID: <7596.c97752670@nixpkgs.nixlore.dev>
In-Reply-To: <7596@nixpkgs.nixlore.dev>
References: <7596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7596#issuecomment-97752670
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I found in term of embedded string binary patching:

http://ohnopub.net/~ohnobinki/bin_replace_string/

Limitation is that the string be shorter.

The other way around was to duplicate the `/etc/*` configuration file generator
so that doing the following (as documented in comments) is possible in one's
nixos expression to automatically generate new configuration file under `/usr/*`.

```
environment.usr."local/Brother/Printer/MFC7860DW/inf/brMFC7860DWfunc".source =
"${pkgs.mfc7860dwlpr}/usr/local/Brother/Printer/MFC7860DW/inf/brMFC7860DWfunc";
```

This thing has not been yet submitted for review. I believe it wouldn't be accepted
anyway as it kind of defeat the (controlled) immutability principle of nixos.
