From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New packages: claws-mail-3.10.1, libetpan-1.5.
Date: Sat, 04 Oct 2014 17:43:51 +0000
Message-ID: <4381.c57913038@nixpkgs.nixlore.dev>
In-Reply-To: <4381@nixpkgs.nixlore.dev>
References: <4381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4381#issuecomment-57913038
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 04 Oct 2014 10:14:43 -0700
Franz Pletz notifications@github.com wrote:

> This was on my TODO list, too. Works well! :+1: 

I've been using it for a few days and it's been working.  I'm not the
biggest user of the plugins.  I left a few plugins out that I couldn't
get to build.
- Notifications work.
- Fancy works, but I needed to enable KDE in my configuration.nix to
  get it to do so, otherwise Claws just displayed the HTML source.
  Previously I had only enabled awesomewm.  I imagine other DEs would
  work as well.  I'm not sure what the runtime dependency is here.
- It generates the following at run-time.
  
    /nix/store/8yf89nf4liqhpbazrypv9r4jghjb5jla-claws-mail-3.10.1/etc/mime.types: fopen: No such file or directory
  
  One use of this is to determine what MIME type to give an
  attachment, and it defaults to application/octet-stream if not
  found.  How does NixOS handle mime types?  I couldn't see a simple
  package I could include in the build to fix this.
- I casually check PGP signatures on emails and now I get the
  following instead when I select an email.  Haven't looked into this
  at all.
  
  ```
  The signature can't be checked - Unsupported protocol
  ```
- I've built it with all features off, all features on, default, and
  each on individually to check the build flags.

## 

Go game editor :: http://khumba.net/projects/goatee :: AGPL, Haskell
I: [pulseaudio] main.c: Fresh high-resolution timers available! Bon appetit!
