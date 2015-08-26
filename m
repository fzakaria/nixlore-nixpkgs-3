From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename `inotifyTools` to `inotify-tools`
Date: Wed, 26 Aug 2015 22:28:47 +0000
Message-ID: <9456.c135195943@nixpkgs.nixlore.dev>
In-Reply-To: <9456@nixpkgs.nixlore.dev>
References: <9456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9456#issuecomment-135195943
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, perhaps, we can save some typing by:

``` nix
{
   # usual package definitions
  foo = bar;
} // lib.mapAttrs (name: builtins.trace "Warning: using a deprecated attribute '${name}'") {
  # Attributes for backward compatibility.
  adobeReader = adobe-reader;
  # ...
}
```

I tested this, and it looks good IMHO. Any reason not to have this change, even in 15.09?
